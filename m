From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Sun, 19 Apr 2020 02:05:46 +0000
Message-ID: <83028.c616006879@nixpkgs.nixlore.dev>
In-Reply-To: <83028@nixpkgs.nixlore.dev>
References: <83028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83028#issuecomment-616006879
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to re-package vollkorn to use mkDerivation instead of fetchzip directly (as pointed in #83537).

I stopped using this font so I have little motivation to do that and I'm closing this PR.

If anyone wants vollkorn packaged for nixpkgs, just ping me here and I'll do that.
