From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Sun, 20 Nov 2022 10:07:35 +0000
Message-ID: <50209.c1321087778@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1321087778
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The package/lockfile reference is some sort of codeload.github.com path, is it normal?
> 
> Hmmm, @andersk can explain better. This is the [relevant commit](https://github.com/zulip/zulip/commit/27eed09a840c408d112205826d2639615d3e679a), and [this commit](https://github.com/zulip/zulip/commit/b5dc35ce47c06e56e53733fbb83a23cd6ab3f4fa) has the rationale.

Hm I get it, but I think it made have sense at a moment, but I wonder if this is still needed. I imagine it would require patching `yarn2nix-moretea` to support this kind of URLs.
