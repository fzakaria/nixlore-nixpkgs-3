From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome-unwrapped: 0.65.0 -> 0.66.0
Date: Wed, 23 Dec 2026 11:31:35 +0000
Message-ID: <606195.c7990892419@nixpkgs.nixlore.dev>
In-Reply-To: <606195@nixpkgs.nixlore.dev>
References: <606195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606195#issuecomment-7990892419
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Cameo007 I think we need to update the release-27.05 notes about the breaking changes or at least a note that a full scan is needed. How do you feel?
> 
> > The database stores all dates in a new format.
> > Run a full scan to get all the fixes in this release.

Makes sense. Especially because the new format is not backwards compatible.
