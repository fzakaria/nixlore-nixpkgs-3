From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Mon, 22 Oct 2018 14:21:06 +0000
Message-ID: <47594.c431849662@nixpkgs.nixlore.dev>
In-Reply-To: <47594@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#issuecomment-431849662
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some changes based on @Mic92's version. I still couldn't figure out how to change permissions for the initial configuration files, so I made a wrapper command that manually copies  those files on first launch.
