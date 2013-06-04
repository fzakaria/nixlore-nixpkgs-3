From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Tue, 04 Jun 2013 11:09:20 +0000
Message-ID: <586.c18902501@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-18902501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it should be a directory... containing links to necessary stuff. It depends. /run/current-system/sw/ could be approximated by /usr/ (although we may be missing stuff from /bin, /sbin and /lib). Some parts don't make sense on non-NixOS, but for others like /run/opengl-driver it's clear what it should contain. I can't say I have a wider knowledge about use cases of /run/ paths in nixpkgs.
