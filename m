From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: Prefer to load Nix libcrypto
Date: Wed, 17 Jan 2018 09:36:35 +0000
Message-ID: <33971.c358248736@nixpkgs.nixlore.dev>
In-Reply-To: <33971@nixpkgs.nixlore.dev>
References: <33971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33971#issuecomment-358248736
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh there is hardcode `+            return cdll.LoadLibrary('@libcrypto@')`
