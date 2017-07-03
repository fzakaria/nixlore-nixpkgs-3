From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive is outdated
Date: Mon, 03 Jul 2017 20:29:12 +0000
Message-ID: <27086.c312728251@nixpkgs.nixlore.dev>
In-Reply-To: <27086@nixpkgs.nixlore.dev>
References: <27086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27086#issuecomment-312728251
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: it only adds `repstopdf` conditionally on having `epstopdf`.  I also tested that.  (`cp` would fail anyway)
