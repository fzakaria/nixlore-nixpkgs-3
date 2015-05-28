From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Liblapack atlas dependency optional
Date: Thu, 28 May 2015 19:56:23 +0000
Message-ID: <8042.c106580198@nixpkgs.nixlore.dev>
In-Reply-To: <8042@nixpkgs.nixlore.dev>
References: <8042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8042#issuecomment-106580198
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti there are advantages to having changes affect two versions at the same time (for example, I don't have to copy/paste the fix I made into each file). That's only a disadvantage when there's something different about the versions which necessitates splitting things up. It's just being DRY. I'm also not sure what makes it hard to read...
