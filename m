From: "imalsogreg" <imalsogreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pHash: init at 0.9.4
Date: Wed, 27 Jun 2018 15:14:00 +0000
Message-ID: <42546.c400710911@nixpkgs.nixlore.dev>
In-Reply-To: <42546@nixpkgs.nixlore.dev>
References: <42546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42546#issuecomment-400710911
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55 Hah, how embarrassing. I assumed the meta fields are checked by `nix build`, which is how I test locally before checking in. Fixed, and noted for next time!
