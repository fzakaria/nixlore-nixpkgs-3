From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sat, 23 May 2020 23:53:02 +0000
Message-ID: <71283.c633155463@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-633155463
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys, checking in again. I have a built and running version of 5.6 running with the RT_PREEMPT patchset. You can see the overlay I use in my personal configuration [here](https://gitlab.com/6AA4FD/stow/-/blob/master/Nix/modules/audio/overlay.nix), but it's obviously not fit for nixpkgs inclusion as it is. As you can see from the overlay, the upstream patch expects a change to the modDirVersion so adding it in a programmatic way would require more careful work than most patches require. For the moment I don't want to do this, but if anyone is either interested in using this or helping write it my mind could be changed.
