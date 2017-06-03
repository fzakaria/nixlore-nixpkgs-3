From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: cleanup and i686 version
Date: Sat, 03 Jun 2017 15:20:43 +0000
Message-ID: <26343.c305981475@nixpkgs.nixlore.dev>
In-Reply-To: <26343@nixpkgs.nixlore.dev>
References: <26343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26343#issuecomment-305981475
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to remove the build directory before the call to `patchelf`.
