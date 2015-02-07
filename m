From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-utils vulnerable to CVE-2014-9622
Date: Sat, 07 Feb 2015 06:36:52 +0000
Message-ID: <6193.c73352598@nixpkgs.nixlore.dev>
In-Reply-To: <6193@nixpkgs.nixlore.dev>
References: <6193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6193#issuecomment-73352598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Injection into bash's eval seems bad enough. It depends what URIs one passes into xdg-open, but still...
