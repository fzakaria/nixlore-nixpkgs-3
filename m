From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.3.0 -> 0.4.1
Date: Thu, 04 Jul 2019 11:52:21 +0000
Message-ID: <63889.c508454936@nixpkgs.nixlore.dev>
In-Reply-To: <63889@nixpkgs.nixlore.dev>
References: <63889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63889#issuecomment-508454936
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silverhook I'd use https://github.com/Mic92/nix-review:
```sh
nix-env -iA nix-review
nix-review pr 63889
./results/elisa/bin/elisa
```
