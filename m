From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp-tip: allow build on Darwin
Date: Tue, 26 Jun 2018 12:44:35 +0000
Message-ID: <42611.c400294196@nixpkgs.nixlore.dev>
In-Reply-To: <42611@nixpkgs.nixlore.dev>
References: <42611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42611#issuecomment-400294196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42611&attempt_id=0fd4dbe3-de7e-49c5-9e84-ac099eb7e4ac)

Attempted: clisp-tip

Partial log (click to expand)
```
these paths will be fetched (4.15 MiB download, 31.64 MiB unpacked):
  /nix/store/lsw7ncsdiydi8y00nn8v04fy9xnshkjk-clisp-2.50pre20171114
  /nix/store/ylqviwlg88wnqx4binxgmshjcpg4d2s4-libffcall-2.1
copying path '/nix/store/ylqviwlg88wnqx4binxgmshjcpg4d2s4-libffcall-2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lsw7ncsdiydi8y00nn8v04fy9xnshkjk-clisp-2.50pre20171114' from 'https://cache.nixos.org'...
/nix/store/lsw7ncsdiydi8y00nn8v04fy9xnshkjk-clisp-2.50pre20171114
```
