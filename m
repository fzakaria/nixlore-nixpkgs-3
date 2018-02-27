From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: sort components when writing them out
Date: Tue, 27 Feb 2018 12:13:42 +0000
Message-ID: <35835.c368854468@nixpkgs.nixlore.dev>
In-Reply-To: <35835@nixpkgs.nixlore.dev>
References: <35835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35835#issuecomment-368854468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35835&attempt_id=65358a03-824e-49dc-a5c0-c68e69033489)

Partial log (click to expand)
```
    long_description=open('README.rst').read(),
  File "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/lib/python3.6/encodings/ascii.py", line 26, in decode
    return codecs.ascii_decode(input, self.errors)[0]
UnicodeDecodeError: 'ascii' codec can't decode byte 0xf0 in position 1820: ordinal not in range(128)
builder for '/nix/store/6pa8n016811wiml5b0d91sm3b5ka0g0x-python3.6-pytest-mock-1.7.0.drv' failed with exit code 1
cannot build derivation '/nix/store/8jnws3x08an89d6lm1l26qv79hd0x05a-python3.6-aiohttp-2.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d6hasd7ilibdm16ngp8cag8xc54qbvgq-python3.6-aiohttp-cors-0.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gkddc2fg0myr2n30kvg648a73wk2rn20-python3.6-pytest-aiohttp-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv' failed
```
