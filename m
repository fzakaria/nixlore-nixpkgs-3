From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop way-cooler?
Date: Sat, 29 Jun 2019 11:43:35 +0000
Message-ID: <63914.c506950999@nixpkgs.nixlore.dev>
In-Reply-To: <63914@nixpkgs.nixlore.dev>
References: <63914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63914#issuecomment-506950999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative could be to mark it with `meta.broken = true;`, so it's relatively easy to access in case someone really wants it.  (But I don't know the particular situation of _this_ package.)
