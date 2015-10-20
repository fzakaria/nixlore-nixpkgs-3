From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-runtime: build using new Runtime build system
Date: Tue, 20 Oct 2015 15:49:57 +0000
Message-ID: <10498.c149611371@nixpkgs.nixlore.dev>
In-Reply-To: <10498@nixpkgs.nixlore.dev>
References: <10498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10498#issuecomment-149611371
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did several minor fixes and optimizations. Among others we now prefetch with MD5 checksums and just use them instead of calling `md5sum` later in `build-runtime.py`.
