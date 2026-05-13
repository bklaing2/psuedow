import { onMount, createSignal, type ComponentProps, onCleanup } from "solid-js"

export component Div(props: ComponentProps<"div"> & { color: string }) {
  let div: HTMLDivElement = null!

  const [angle, setAngle] = createSignal(45)
  const [distance, setDistance] = createSignal(0)

  onMount(() => {
    window.addEventListener("mousemove", updateAngle)
    window.addEventListener("mousemove", updateDistance)

    onCleanup(() => window.removeEventListener("mousemove", updateAngle))
    onCleanup(() => window.removeEventListener("mousemove", updateDistance))
  })

  function updateAngle({ clientX: mouseX, clientY: mouseY }: MouseEvent) {
    const rect = div.getBoundingClientRect()

    const x = rect.left + rect.width / 2
    const y = rect.top + rect.height / 2

    const dx = x - mouseX
    const dy = y - mouseY

    // atan2 returns radians, convert to degrees
    const degrees = (Math.atan2(dy, dx) * 180) / Math.PI

    setAngle(degrees)
  }

  function updateDistance({ clientX: mouseX, clientY: mouseY }: MouseEvent) {
    const rect = div.getBoundingClientRect()

    const x = rect.left + rect.width / 2
    const y = rect.top + rect.height / 2

    const dx = x - mouseX
    const dy = y - mouseY

    const distance = Math.sqrt(dx * dx + dy * dy)

    setDistance(distance)
  }

  <div ref={div} class="w-16 h-16 rounded-none psuedow" style={`--color: ${props.color}; background-color: var(--color); --angle: ${angle()}deg; --distance: ${distance()};`}>
    {props.children}
  </div>
}
