From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange aws-sdk-cpp rpath-fu leads to huge Nix closures
Date: Mon, 17 Jul 2017 13:34:36 +0000
Message-ID: <27348.c315757039@nixpkgs.nixlore.dev>
In-Reply-To: <27348@nixpkgs.nixlore.dev>
References: <27348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27348#issuecomment-315757039
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux:

```
$ du -shc $(nix-store -qR /nix/store/7nmq3ywfwc0zphq492ibnqal0m3rfxpl-aws-sdk-cpp-1.0.153)
22M     /nix/store/i95x934ljf3ginapkmqs2rrik472zlnx-glibc-2.25
112K    /nix/store/069ir6yxjpzlvh0wlcl0g7zsgygsafng-zlib-1.2.11
3.4M    /nix/store/c9fg9z6a74n6f3g94q5d3k704b5wfm6x-openssl-1.0.2l
4.8M    /nix/store/iycp77v1k10f9f8q3mc85b1ndsi8lw2w-gcc-5.4.0-lib
196K    /nix/store/g16imcpayjdsil2vv6rv7pw45fpn9b4r-nghttp2-1.20.0-lib
220K    /nix/store/ycprbb2gv9kr5rzgl3v8dy9dxad840dv-libssh2-1.8.0
540K    /nix/store/yb75z74k2c0nrf78hfwcy3cah0pfvq6n-curl-7.54.1
155M    /nix/store/7nmq3ywfwc0zphq492ibnqal0m3rfxpl-aws-sdk-cpp-1.0.153
186M    total
```
