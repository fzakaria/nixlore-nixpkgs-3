From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python pylama update
Date: Sat, 13 Oct 2018 08:18:14 +0000
Message-ID: <47895.c429521695@nixpkgs.nixlore.dev>
In-Reply-To: <47895@nixpkgs.nixlore.dev>
References: <47895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47895#issuecomment-429521695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47895&attempt_id=1364ef72-5adc-43fc-b29d-b9ffb3ec3902)

Attempted: python3Packages.eradicate, python3Packages.pylama

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pylama-7.5.5
/private/tmp/nix-build-python3.6-pylama-7.5.5.drv-0/pylama-7.5.5
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ah8ccri90bkd7mgh6dpfasbqzl9jsiz-python3.6-pylama-7.5.5/lib  /nix/store/0ah8ccri90bkd7mgh6dpfasbqzl9jsiz-python3.6-pylama-7.5.5/bin
patching script interpreter paths in /nix/store/0ah8ccri90bkd7mgh6dpfasbqzl9jsiz-python3.6-pylama-7.5.5
wrapping `/nix/store/0ah8ccri90bkd7mgh6dpfasbqzl9jsiz-python3.6-pylama-7.5.5/bin/pylama'...
/nix/store/cx16z6vil9f45wwi0f969nqlx8j0h7bi-python3.6-eradicate-0.2.1
/nix/store/0ah8ccri90bkd7mgh6dpfasbqzl9jsiz-python3.6-pylama-7.5.5
```
