From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtags: 2.8-p1 -> 2.10
Date: Thu, 01 Jun 2017 22:15:12 +0000
Message-ID: <26280.c305635793@nixpkgs.nixlore.dev>
In-Reply-To: <26280@nixpkgs.nixlore.dev>
References: <26280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26280#issuecomment-305635793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `fetchgit` (with submodules ?) is not so reproducible as it should be. It could be something fs related, which leads to a deviation in the checksum. However this is the first time I encounter that.
