From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfcrop, contained in texlive's collection-binextra misses a runtime dependency to ghostscript
Date: Sat, 02 Sep 2017 00:08:29 +0000
Message-ID: <28411.c326707783@nixpkgs.nixlore.dev>
In-Reply-To: <28411@nixpkgs.nixlore.dev>
References: <28411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28411#issuecomment-326707783
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat why not just patch the source file directly instead? (That way there's no potential for new collisions, and I also think it's 'cleaner'.) Is it cause the build process for it is too automated and hard to modify, or something?
