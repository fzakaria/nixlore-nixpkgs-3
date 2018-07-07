From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice ignores /etc/libreoffice/sofficerc
Date: Sat, 07 Jul 2018 09:55:52 +0000
Message-ID: <43099.c403204015@nixpkgs.nixlore.dev>
In-Reply-To: <43099@nixpkgs.nixlore.dev>
References: <43099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43099#issuecomment-403204015
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, it does mirror the code in its complications…

Apparently `soffice -env:INIFILENAME=file:///tmp/sofficerc` works that reduces the search area a bit
