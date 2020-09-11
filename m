From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: binutils-2.31.1: 11 advisories
Date: Fri, 11 Sep 2020 09:52:06 +0000
Message-ID: <88271.c690993747@nixpkgs.nixlore.dev>
In-Reply-To: <88271@nixpkgs.nixlore.dev>
References: <88271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88271#issuecomment-690993747
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a very quick look, CVE-2018-1000876 seems to have far the worst description, so perhaps we can try to patch it in the stable releases or something like that.  (For instance, memory leaks in binutils don't worry me that much.)
