From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Define what unfree means
Date: Fri, 16 Sep 2016 18:54:53 +0000
Message-ID: <18557.c247679463@nixpkgs.nixlore.dev>
In-Reply-To: <18557@nixpkgs.nixlore.dev>
References: <18557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18557#issuecomment-247679463
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the whole `meta.license` thing tends to be vague. For example, there are loads of packages where different _source_ files come under different licenses; not all of those necessarily affect the resulting binary files, etc.

Personally, when I care for precise info, I go to corresponding [Debian copyright file](http://metadata.ftp-master.debian.org/changelogs//main/b/bash/bash_4.3-11_copyright).

IMHO the very purpose of `licenses.unfree` is that you don't want to go into details about that non-standard license, often a long custom EULA text.

EDIT: note that I'm no lawyer and only a single opinion from the community...
