From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-open5 outputs an error
Date: Thu, 22 Feb 2018 07:31:55 +0000
Message-ID: <34964.c367591622@nixpkgs.nixlore.dev>
In-Reply-To: <34964@nixpkgs.nixlore.dev>
References: <34964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34964#issuecomment-367591622
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you familiar with ```nixos-rebuild build-vm```? You can do something like this:

```sh
nixos-rebuild build-vm \
              -I nixos-config=path_to_a_minimal_config \
              -I nixpkgs=your_checked_out_nixpkgs
```
