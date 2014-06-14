From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override fontconfig
Date: Sat, 14 Jun 2014 09:44:30 +0000
Message-ID: <1827.c46083450@nixpkgs.nixlore.dev>
In-Reply-To: <1827@nixpkgs.nixlore.dev>
References: <1827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1827#issuecomment-46083450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought all fontconfig *.d directories are processed in parallel, so adding 99-\* into either should be able to override anything. I recently read the docs, but I'm not sure about this.
