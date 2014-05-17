From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: Update to 5.1.2
Date: Sat, 17 May 2014 01:31:43 +0000
Message-ID: <2653.c43394058@nixpkgs.nixlore.dev>
In-Reply-To: <2653@nixpkgs.nixlore.dev>
References: <2653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2653#issuecomment-43394058
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**DON'T MERGE THIS JUST YET**

After losing a couple hours trying to connect via SSH to a fresh VM instance, I realized that the user in question wasn't in `/etc/passwd`. _I have no idea why this is so_, but I can only assume that
- This expression is broken at the moment, or
- Something else in NixOS needs to change to support version 5.1.2.

Assistance would be greatly appreciated.
