From: "yaya1910" <yaya1910@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: API_ID_PUBLISHED_FLOOD at Telegram Desktop (api_id override?)
Date: Wed, 14 Oct 2020 16:00:37 +0000
Message-ID: <55271.c708499488@nixpkgs.nixlore.dev>
In-Reply-To: <55271@nixpkgs.nixlore.dev>
References: <55271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55271#issuecomment-708499488
X-GitHub-Login: yaya1910
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Issue description
> The issue and not nixos-related solution are described here in detail: [telegramdesktop/tdesktop#4717](https://github.com/telegramdesktop/tdesktop/issues/4717)
> 
> The problem is an `API_ID_PUBLISHED_FLOOD` error on any login, which is caused by 'compromised' `api_id`, which AFAIK is being produced at per-user basis and not intended to be used by distro maintainers.
> 
> There's not much disk space and confidence to keep unstable channel constantly upgraded just because of one particular parameter.
> 
> I suggest implementing an override for the `tdesktop` package, which enables for users to provide their own `api_id` and `api_hash` just to comply with Telegram's terms of use.
> 
> ### Steps to reproduce
> * install `tdesktop` from stable or unstable channel
> * try logging in with your phone number
> 
> ## Technical details
> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
> results.
> 
> * system: `"x86_64-linux"`
> * host os: `Linux 4.19.14, NixOS, 19.03pre166331.f9bd1533773 (Koi)`
> * multi-user?: `yes`
> * sandbox: `yes`
> * version: `nix-env (Nix) 2.2`
> * channels(root): `"nixos-18.09.1922.97e0d53d669, nixpkgs-19.03pre166331.f9bd1533773"`
> * nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I just had this issue occur to me. Where can I get the 'tdesktop' please? Thank you.
