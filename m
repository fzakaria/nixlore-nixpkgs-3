From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix configureFlags #14256
Date: Thu, 31 Mar 2016 16:53:35 +0000
Message-ID: <14343.c204019264@nixpkgs.nixlore.dev>
In-Reply-To: <14343@nixpkgs.nixlore.dev>
References: <14343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14343#issuecomment-204019264
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$(out)` should also enforce expansion at configuration time.
