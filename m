From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Tue, 09 Jun 2020 12:03:03 +0000
Message-ID: <79391.c641244784@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-641244784
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how far this PR is

Frankly I don't know. While I fixed some core stuff (i.e. `bintuils` and `gcc*` though most of the `gcc` fixes became obsolete due to recent upstream releases), I had several iterations of rebasing onto `staging` in the past to get a useful result due to several core-packages being broken on `staging` occasionally.

https://hydra.nixos.org/eval/1591646 seems quite useful, I'll start fixing stuff when I have time to. As soon as I have looked closer at this eval, I can probably estimate how far this is.

> if we had a smaller jobset for this work?

What do you mean by "smaller"? Less packages, less architectures or less scheduling shares on Hydra? :)
