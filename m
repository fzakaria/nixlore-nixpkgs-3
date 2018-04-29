From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix stdenv.system check -- should be hostPlatform
Date: Sun, 29 Apr 2018 09:55:42 +0000
Message-ID: <39666.c385239680@nixpkgs.nixlore.dev>
In-Reply-To: <39666@nixpkgs.nixlore.dev>
References: <39666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39666#issuecomment-385239680
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like something that could be fixed in stdenv as well, given that `isx86_64` et al already refer to `hostPlatform` ones.
