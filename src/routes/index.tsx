import { createFileRoute } from '@tanstack/solid-router'
import { Div } from '../components/psuedow.tsrx'

export const Route = createFileRoute('/')({ component: Home })

function Home() {
  return (
    <div class="size-dvh bg-gray-200 grid grid-cols-3 grid-rows-3 grid-flow-col gap-24 items-center justify-center justify-items-center">
      <Div color="red" />
      <Div color="blue" />
      <Div color="green" />
      <Div color="white" />
      <Div color="black" />
      <Div color="yellow" />
      <Div color="purple" />
      <Div color="orange" />
      <Div color="indigo" />
    </div>
  )
}
