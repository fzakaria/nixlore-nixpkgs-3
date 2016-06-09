From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 12:27:01 +0000
Message-ID: <16017.c224879526@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224879526
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm that permission error sounds to me like the bug that was in `nox-0.0.2` (https://github.com/madjar/nox/issues/30). It's suppossed to be fixed in `nox-0.0.3`. I'm not sure which version of `nox` the Travis scripts are pulling. If you can build fine locally with `nox-review` then you can safely ignore it.
