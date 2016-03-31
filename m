From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix configureFlags #14256
Date: Thu, 31 Mar 2016 17:16:50 +0000
Message-ID: <14343.c204030036@nixpkgs.nixlore.dev>
In-Reply-To: <14343@nixpkgs.nixlore.dev>
References: <14343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14343#issuecomment-204030036
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub We tried that already, but that doesn't seem to work. I'm not sure why because I can see other packages using `$(out)` in their configureFlags. :confused:
