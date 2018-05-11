From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal: 0.7.0 -> 0.8.0
Date: Fri, 11 May 2018 07:25:07 +0000
Message-ID: <40320.c388283665@nixpkgs.nixlore.dev>
In-Reply-To: <40320@nixpkgs.nixlore.dev>
References: <40320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40320#issuecomment-388283665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40320&attempt_id=29f3c5ea-1cee-4c59-83e5-2b61f96a2c3e)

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
/nix/store/8cafzxn7ffa6kzy55xf7y0hslgwnn4br-remarshal-0.8.0
```
