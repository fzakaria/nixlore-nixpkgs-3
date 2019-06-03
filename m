From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda can't find standard library modules
Date: Mon, 03 Jun 2019 00:28:00 +0000
Message-ID: <62546.c498078729@nixpkgs.nixlore.dev>
In-Reply-To: <62546@nixpkgs.nixlore.dev>
References: <62546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62546#issuecomment-498078729
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info:

```
$ sudo find / -name IO.agda
/nix/store/ljcr12pj1zspiyi4w5s421j8xx4h0wxh-agda-stdlib-1.0/share/agda/IO.agda
/nix/store/nkiqj8c08sa7x05vabig6m6bfj5sv731-Agda-2.5.4.1-data/share/ghc-8.4.4/x86_64-linux-ghc-8.4.4/Agda-2.5.4.1/lib/prim/Agda/Builtin/IO.agda
/nix/store/yrcgczibkkx3zgry8g44l9gamz0k87fh-Agda-2.6.0.1-data/share/ghc-8.6.5/x86_64-linux-ghc-8.6.5/Agda-2.6.0.1/lib/prim/Agda/Builtin/IO.agda
```
