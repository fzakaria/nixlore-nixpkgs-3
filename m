From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 02 Apr 2020 18:33:46 +0000
Message-ID: <61253.c608031965@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-608031965
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just errored out (no hang) on my i7-9800X with your example...3000+ tests failed due to https://github.com/aleju/imgaug/issues/537.

Edit: turns out imgaug hangs on my AVX2-only cpu as well on the branch of this PR. Seems like on latest Nixpkgs master, imgaug tests fail instead
