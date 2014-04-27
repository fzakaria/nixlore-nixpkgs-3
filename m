From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromiumWrapper creates two .desktop files (none with working icon)
Date: Sun, 27 Apr 2014 16:51:28 +0000
Message-ID: <2420.c41501783@nixpkgs.nixlore.dev>
In-Reply-To: <2420@nixpkgs.nixlore.dev>
References: <2420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2420#issuecomment-41501783
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, adding the mime types would be a good idea to add to the Firefox wrapper as well.
I'm pushing this into `master` and `release-14.04`, so that at least the duplicate icon is fixed.

@edolstra @wizeman: Any comments on this? Does Firefox get correctly picked up for URLs?
