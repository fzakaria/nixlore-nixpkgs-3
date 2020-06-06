From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-bin: init at 3.3.0.1492
Date: Sat, 06 Jun 2020 18:57:29 +0000
Message-ID: <55558.c640103780@nixpkgs.nixlore.dev>
In-Reply-To: <55558@nixpkgs.nixlore.dev>
References: <55558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55558#issuecomment-640103780
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this seems ok - too bad it uses a binary install while the source is at https://www.github.com/SonarSource/sonar-scanner-cli

I'm a bit conflicted, on the one hand it's Java so compiling ourselves won't make much of a difference, OTOH we try to be a from-source distro.

@peterromfeldhk what do you think? If you prefer maintaining the binary version I'll just merge it.
