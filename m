From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sun, 24 Sep 2017 05:54:33 +0000
Message-ID: <29675.c331689184@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331689184
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is frustrating. What line is that error referring to?

Because I might not be knowledgeable enough with nix lang here, @vcunat do you see anything wrong in the code in my previous comment here?

> Also, is it possible the reason that snippet is throwing an error when placed inside packageOverides due to the `super: let self = super.pkgs` statement?

That could be it, but I'm not sure how to work around that unfortunately. :confused: I forgot what it does, do you know why that's needed for `myHaskellEnv`?
