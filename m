From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyipp: fix build
Date: Thu, 31 Dec 2026 04:34:04 +0000
Message-ID: <609546.c8244284546@nixpkgs.nixlore.dev>
In-Reply-To: <609546@nixpkgs.nixlore.dev>
References: <609546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609546#issuecomment-8244284546
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had pyipp in my `extraPackages`, I didn't know it got replaced in Home Assistant.

Knowing that, I don't have a usecase for it, but I'll leave this PR open until it's removed, better to have a working unused package than a broken unused package.
