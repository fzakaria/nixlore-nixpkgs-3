From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: support Haskell Program Coverage (HPC)
Date: Tue, 14 Feb 2017 16:14:58 +0000
Message-ID: <22797.c279753774@nixpkgs.nixlore.dev>
In-Reply-To: <22797@nixpkgs.nixlore.dev>
References: <22797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22797#issuecomment-279753774
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti what do you mean exactly? Do you mean that when `doCoverage = true` I should switch to `--enable-library-coverage` when GHC > 7.4.2 && < 7.8 and use `--enable-coverage` when GHC >= 7.8 and raise an error otherwise? Maybe this logic is too complex for a feature which is disabled by default.
