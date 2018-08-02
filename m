From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 16:23:57 +0000
Message-ID: <44367.c409985914@nixpkgs.nixlore.dev>
In-Reply-To: <44367@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#issuecomment-409985914
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, there are also cases in Nixpkgs where we import `hostPlatforms`, `buildPlatforms` from pkgs instead of using `stdenv.hostPlatforms` etc.. Can we fix up those cases to be consistent?
