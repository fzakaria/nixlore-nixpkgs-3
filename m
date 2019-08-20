From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Tue, 20 Aug 2019 14:35:50 +0000
Message-ID: <34058.c523044001@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#issuecomment-523044001
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #66588 is through, I should probably change this to use the newly introduced `--silent` option. Other than that, this seems to be ready actually.
