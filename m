From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdv: init at 1.6.3
Date: Wed, 21 Mar 2018 15:27:59 +0000
Message-ID: <37495.c374978971@nixpkgs.nixlore.dev>
In-Reply-To: <37495@nixpkgs.nixlore.dev>
References: <37495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37495#issuecomment-374978971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37495&attempt_id=d9149473-9e27-4831-888b-60095344daaa)

Attempted: python2.pkgs.mdv, python3.pkgs.mdv

Partial log (click to expand)
```
writing manifest file 'mdv.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
!! Could not derive your terminal width !!
/nix/store/5lc2xjcz7xm4cgqymcsqy8j63b2a7b4f-python2.7-mdv-1.6.3
/nix/store/bfgv77gfa559m3gczgg44l5bl0mgq1y7-python3.6-mdv-1.6.3
```
