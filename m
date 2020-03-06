From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 6.4.10 -> 8.0.2
Date: Fri, 06 Mar 2020 19:29:39 +0000
Message-ID: <80607.c595924461@nixpkgs.nixlore.dev>
In-Reply-To: <80607@nixpkgs.nixlore.dev>
References: <80607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80607#issuecomment-595924461
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Issue:** The version of croc reported by output does not match 6.4.11. See...
> 
> ```shell
> -> nix-build -A croc .
> /nix/store/ips47s5xbj0cw1dwziff7n4mxyjs670d-croc-6.4.11
> -> ./result/bin/croc --version
> croc version v6.4.10-073569f
> ```

Version 8.0.2 **kinda** addresses this: output of option -v now reports
`croc version v8.0.1-2d6206b`

additionally it has some better error messages
