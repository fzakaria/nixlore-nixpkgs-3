From: "AlyMoh" <AlyMoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio option extraModules does not exist
Date: Sun, 17 Feb 2019 15:12:03 +0000
Message-ID: <55761.c464468726@nixpkgs.nixlore.dev>
In-Reply-To: <55761@nixpkgs.nixlore.dev>
References: <55761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55761#issuecomment-464468726
X-GitHub-Login: AlyMoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `18.09` is based upon it's own branch, not `master`, you can find it's current status in https://github.com/NixOS/nixpkgs-channels/tree/nixos-18.09. What you want is present in `master` whose channel "equivalent" is the `unstable` series. So to use `hardware.pulseaudio.extraConfig` you would switch to one of the `unstable` channels.
>
> Though if you really prefer the stable channel, you can try disabling the module(s) in `<nixpkgs>` while importing the new ones from your own nixpkgs, though this might not be a plug and play since there might have been other imports needed.

Ah OK, understood. Thank you so much for the help!
