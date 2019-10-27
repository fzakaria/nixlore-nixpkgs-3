From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport 19.09: vcv-rack: Fix issues from missing upstream dependency
Date: Sun, 27 Oct 2019 09:19:21 +0000
Message-ID: <72042.c546676212@nixpkgs.nixlore.dev>
In-Reply-To: <72042@nixpkgs.nixlore.dev>
References: <72042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72042#issuecomment-546676212
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it using `nix-review` on NixOS 19.09 and it works fine. I did not get the part about Darwin, because this package is only for linux, according to the metadata.
