From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Wed, 28 Oct 2020 16:35:50 +0000
Message-ID: <71283.c718056907@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-718056907
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeffreyBenjaminBrown 

>  I have to switch between PulseAudio to JACK manually by starting and stopping QjackCtl, which application I open manually each time I boot. I don't know if that's optimal but it works.

Have you ever tried starting QjackCtl as `pasuspender qjackctl`? It should stop PulseAudio, and restart it as soon as qjackctl is stopped.
