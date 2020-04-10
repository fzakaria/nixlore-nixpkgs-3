From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Fri, 10 Apr 2020 16:14:32 +0000
Message-ID: <83909.c612101932@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-612101932
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I splitted the diff of aaf2b1e7e5bc9ebf7af2adc853c0c5c0880a0da5 into smaller 10000 lines chunks:

- [x] [splitai.txt](https://github.com/NixOS/nixpkgs/files/4462345/splitai.txt)
- [x] [splitah.txt](https://github.com/NixOS/nixpkgs/files/4462346/splitah.txt)
- [x] [splitag.txt](https://github.com/NixOS/nixpkgs/files/4462347/splitag.txt)
- [x] [splitaf.txt](https://github.com/NixOS/nixpkgs/files/4462348/splitaf.txt)
- [x] [splitae.txt](https://github.com/NixOS/nixpkgs/files/4462349/splitae.txt)
- [x] [splitad.txt](https://github.com/NixOS/nixpkgs/files/4462350/splitad.txt)
- [x] [splitac.txt](https://github.com/NixOS/nixpkgs/files/4462351/splitac.txt)
- [x] [splitab.txt](https://github.com/NixOS/nixpkgs/files/4462352/splitab.txt)
- [x] [splitaa.txt](https://github.com/NixOS/nixpkgs/files/4462353/splitaa.txt)

Pick a random one and post if you have reviewed it. Best viewed with: `nix-shell -p bat` and `bat -l diff ./splitaa.txt`
