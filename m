From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Wed, 28 Oct 2020 16:26:30 +0000
Message-ID: <71283.c718050910@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-718050910
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's [my config](https://github.com/JeffreyBenjaminBrown/nixos-experiments). I use JACK and QjackCtl. I have to switch between PulseAudio to JACK manually by starting and stopping QjackCtl, which application I open manually each time I boot. I don't know if that's optimal but it works.

The repo also includes a lot of stuff to ignore that's just me learning NixOS.
