From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: fix cross compilation
Date: Fri, 13 Mar 2020 09:32:28 +0000
Message-ID: <80778.c598632050@nixpkgs.nixlore.dev>
In-Reply-To: <80778@nixpkgs.nixlore.dev>
References: <80778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80778#issuecomment-598632050
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 To be honest, I don't remember why I put the custom build phase in there. I have vague memories of the build failing without it in earlier versions. Cross-compilation did not work with the custom build phase? Just trying to grasp the motivation. Besides that lgtm.

**Edit:** Nevermind the question... got it.
