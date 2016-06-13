From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: xindy is not available
Date: Mon, 13 Jun 2016 19:29:45 +0000
Message-ID: <16207.c225683223@nixpkgs.nixlore.dev>
In-Reply-To: <16207@nixpkgs.nixlore.dev>
References: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207#issuecomment-225683223
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another error should be fixed up in d0eb0ef (replacing the previous patch). I don't get why it's trying to locate files on different paths than it installed to...
