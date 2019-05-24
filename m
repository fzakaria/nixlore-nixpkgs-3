From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addOpenGLRunpath: only apply to ELF files
Date: Fri, 24 May 2019 21:57:10 +0000
Message-ID: <61973.c495798692@nixpkgs.nixlore.dev>
In-Reply-To: <61973@nixpkgs.nixlore.dev>
References: <61973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61973#issuecomment-495798692
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A nonexisting path gets passed to `addOpenGLRunpath` (possibly an unexpanded glob) and `isELF` returns false?
