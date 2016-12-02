From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat3: init at 3.10
Date: Fri, 02 Dec 2016 17:03:40 +0000
Message-ID: <20826.c264505531@nixpkgs.nixlore.dev>
In-Reply-To: <20826@nixpkgs.nixlore.dev>
References: <20826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20826#issuecomment-264505531
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 3 isn't backwards compatible with version 2, so I figured creating a new package would be the safest option.

On the other hand, I can't see any downsides of upgrading to version 3, so maybe replacing the version 2 package is a better idea.
