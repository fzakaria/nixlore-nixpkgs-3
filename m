From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: Fix pkgconfig being placed correctly
Date: Fri, 24 Apr 2020 12:46:43 +0000
Message-ID: <85935.c618987298@nixpkgs.nixlore.dev>
In-Reply-To: <85935@nixpkgs.nixlore.dev>
References: <85935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85935#issuecomment-618987298
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing a mass-rebuild because our `openssh` package depends on this.  I'm rebasing to staging
