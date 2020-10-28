From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Wed, 28 Oct 2020 16:41:45 +0000
Message-ID: <71283.c718060536@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-718060536
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pasuspender qjackctl` ... should stop PulseAudio, and restart it as soon as qjackctl is stopped.

That's already what happens. I launch `qjackctl` from KDE's launcher in the corner, and nothing changes until I press play on QJackCtl, at which point JACK is on and PulseAudio is off, and then when I stop QJackCtl the reverse happens.
