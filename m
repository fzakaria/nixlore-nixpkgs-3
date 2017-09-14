From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice is outdated
Date: Thu, 14 Sep 2017 16:40:06 +0000
Message-ID: <29379.c329539970@nixpkgs.nixlore.dev>
In-Reply-To: <29379@nixpkgs.nixlore.dev>
References: <29379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29379#issuecomment-329539970
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is that the download list now has fields like ODFGEN_SHA256SUM instead of ODFGEN_MD5SUM. So generate-libreoffice-srcs.py needs to be adapted for this.

@chris-martin @7c6f434c
