From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.entrypoints: fix python2 build
Date: Tue, 30 Oct 2018 13:40:54 +0000
Message-ID: <49458.c434304835@nixpkgs.nixlore.dev>
In-Reply-To: <49458@nixpkgs.nixlore.dev>
References: <49458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49458#issuecomment-434304835
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau python-unstable branch isn't a continuously used branch and often force pushed to as well. If you have a large rebuild, it should target staging instead.
