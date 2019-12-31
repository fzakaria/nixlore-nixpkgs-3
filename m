From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackagesFor: wireguard: respect supported kernel versions
Date: Tue, 31 Dec 2019 08:38:04 +0000
Message-ID: <76722.c569889172@nixpkgs.nixlore.dev>
In-Reply-To: <76722@nixpkgs.nixlore.dev>
References: <76722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76722#issuecomment-569889172
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thanks! TIL about custom merge strategies for types in the module system :slightly_smiling_face:.

rebased on master and addressed review comments:

- `stenv.lib` -> `lib`
- rm lower bound
