From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace unrar with unarchiver
Date: Tue, 12 Jul 2016 06:42:36 +0000
Message-ID: <16868.c231951048@nixpkgs.nixlore.dev>
In-Reply-To: <16868@nixpkgs.nixlore.dev>
References: <16868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16868#issuecomment-231951048
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not know that 7z supports unpacking of RAR 2/3/4/5. That is great news.

> 7-Zip 9.20 supports RAR 2/3/4 formats only and doesn't support RAR5 archives. But latest versions of 7-Zip supports RAR5 archives.
> http://www.7-zip.org/faq.html

So the unrar dependency can probably go from ark and callibre.
