From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsdiff: adopt and clean up
Date: Fri, 28 Mar 2014 23:49:58 +0000
Message-ID: <2024.c38979383@nixpkgs.nixlore.dev>
In-Reply-To: <2024@nixpkgs.nixlore.dev>
References: <2024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2024#issuecomment-38979383
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Done. I rewrote the commit message - you were right, I overlooked that the builder set the proper installation dir.

Anyway, I still think this is better - the build is so trivial anyway there's no need for a custom build script, and the `sed` step IMO is confusing.

This should be ready to merge.
