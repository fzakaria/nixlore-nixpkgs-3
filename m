From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake fails on OS X 10.10 (GTK2)
Date: Thu, 04 Jun 2015 05:08:22 +0000
Message-ID: <8165.c108725607@nixpkgs.nixlore.dev>
In-Reply-To: <8165@nixpkgs.nixlore.dev>
References: <8165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8165#issuecomment-108725607
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this may have been because @sellout had gtk installed in `/Library/Frameworks` (https://trac.macports.org/ticket/45531)
