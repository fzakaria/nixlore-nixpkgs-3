From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap : 4.4.12 -> 4.8.3
Date: Fri, 03 Jun 2016 16:44:07 +0000
Message-ID: <15939.c223630663@nixpkgs.nixlore.dev>
In-Reply-To: <15939@nixpkgs.nixlore.dev>
References: <15939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15939#issuecomment-223630663
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of cleanups and improvements. Now also built on nixos.

The basic build is still doing something useful (building the main gap system), the extra parts are building the packages (which is held together with string somewhat as you can see, but that is a general GAP problem).
