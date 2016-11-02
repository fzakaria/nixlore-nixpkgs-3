From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 7
Date: Wed, 02 Nov 2016 15:06:15 +0000
Message-ID: <20078.c257892657@nixpkgs.nixlore.dev>
In-Reply-To: <20078@nixpkgs.nixlore.dev>
References: <20078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20078#issuecomment-257892657
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just took a quick look at `gnutar` and it needs to be changed to pull from git. But something is wrong with `fetchgit`, it complains about an issue in `cpio` of all things. Not really sure what to do.
