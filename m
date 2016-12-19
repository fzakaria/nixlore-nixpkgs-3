From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install google-fonts: hash mismatch
Date: Mon, 19 Dec 2016 20:01:13 +0000
Message-ID: <20282.c268063208@nixpkgs.nixlore.dev>
In-Reply-To: <20282@nixpkgs.nixlore.dev>
References: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282#issuecomment-268063208
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixos-rebuild switch --upgrade`, and now my version is up to "16.09.1272.81428dd", which still starts with 16.09 and therefore is not unstable. Why did it not upgrade me to unstable? Here is the output of `nix-channel --list`:

```
nixos https://nixos.org/channels/nixos-unstable
```
