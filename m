From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locate: `/var/cache/locatedb': No such file or directory
Date: Sun, 25 Jun 2017 08:52:55 +0000
Message-ID: <17397.c310890893@nixpkgs.nixlore.dev>
In-Reply-To: <17397@nixpkgs.nixlore.dev>
References: <17397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17397#issuecomment-310890893
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be possible to have some hook in nixpkgs that ensures that the directory is created when `findutils` is installed?

(Disclaimer: I'm pretty new to the nix ecosystem)
