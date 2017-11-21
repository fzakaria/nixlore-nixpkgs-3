From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 21 Nov 2017 02:48:15 +0000
Message-ID: <30484.c345899910@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345899910
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 You are welcome!

After this PR (not in `master` yet), binutils ship `windres` utility. These packages attempt to use it and fail to build:

- [freedink](https://hydra.nixos.org/build/64500266)
- [gravit](https://hydra.nixos.org/build/64500614)
- [macopix](https://hydra.nixos.org/build/64499971)
- [pdf2djvu](https://hydra.nixos.org/build/64187074)
- [schismtracker](https://hydra.nixos.org/build/64498881)
