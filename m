From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi broken in 16.09 with kodi
Date: Wed, 12 Oct 2016 21:56:39 +0000
Message-ID: <19480.c253351698@nixpkgs.nixlore.dev>
In-Reply-To: <19480@nixpkgs.nixlore.dev>
References: <19480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19480#issuecomment-253351698
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libva is in buildinputs, but from http://hydra.nixos.org/build/41894624/log/raw:

```
checking for LIBVA... no
== Could not find libva. VAAPI support disabled. ==
```
