From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon not working
Date: Mon, 15 Apr 2019 21:03:23 +0000
Message-ID: <57327.c483417840@nixpkgs.nixlore.dev>
In-Reply-To: <57327@nixpkgs.nixlore.dev>
References: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-483417840
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up I've never been able to get Pantheon to work with i3.

If it's not expected to work, maybe there should a nix assertion that says so?

-------- Original Message --------
On Apr 15, 2019, 12:31, worldofpeace wrote:

> I've disabled pantheon's greeter because it's problematic when switching desktopManagers
>
> - [9fa96de](https://github.com/NixOS/nixpkgs/commit/9fa96de60990a99757a1d14cdf75e131e0c2b649)
> - [c7de698](https://github.com/NixOS/nixpkgs/commit/c7de6984f5c35e135dae6f8602cfd5b8c5d17702)
> - https://nixos.org/nixos/manual/release-notes.html#note
>
> Do you have those commits, and have you tried just using the default gtk lightdm greeter?
>
> Beyond that I can't help much more without logs.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-483386841), or [mute the thread](https://github.com/notifications/unsubscribe-auth/AQDMRpFIAdlwSrlDdcUj1cVddMgrbwqLks5vhNOkgaJpZM4bnrui).
