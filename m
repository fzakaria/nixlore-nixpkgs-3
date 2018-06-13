From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal: supports darwin
Date: Wed, 13 Jun 2018 07:41:53 +0000
Message-ID: <41910.c396845026@nixpkgs.nixlore.dev>
In-Reply-To: <41910@nixpkgs.nixlore.dev>
References: <41910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41910#issuecomment-396845026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41910&attempt_id=449f5b0b-2a1c-463a-a79b-9182a46ecc12)

Attempted: remarshal

Partial log (click to expand)
```
                        input format
  -of {json,toml,yaml}, --output-format {json,toml,yaml}
                        output format
  --indent-json         indent JSON output
  --yaml-style {,',",|,>}
                        YAML formatting style
  --wrap WRAP           wrap the data in a map type with the given key
  --unwrap UNWRAP       only output the data stored under the given key
  -v, --version         show program's version number and exit
/nix/store/2yxpqh18lmqnp7gr0glqdqzlv7vxmii6-remarshal-0.8.0
```
