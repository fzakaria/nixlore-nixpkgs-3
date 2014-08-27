From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] SmartOS fixes, and some new packages.
Date: Wed, 27 Aug 2014 09:08:04 +0000
Message-ID: <2117.c53544175@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117#issuecomment-53544175
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome work. The only controversial change is the sysroot, which got reverted in staging: https://github.com/NixOS/nixpkgs/commit/5c53f22 . Also I guess this PR should target staging because of the mass rebuild.
