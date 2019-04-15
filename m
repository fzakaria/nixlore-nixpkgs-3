From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy304: dead link (again)
Date: Mon, 15 Apr 2019 20:57:16 +0000
Message-ID: <59354.c483415715@nixpkgs.nixlore.dev>
In-Reply-To: <59354@nixpkgs.nixlore.dev>
References: <59354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59354#issuecomment-483415715
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baracoder Regarding your last question, it depends on how big is the patch. We would generally prefer to fetch it from somewhere. Also we probably are using quite a few other debian/ubuntu patches already. I wonder how do we solve the issue of link stability. Perhaps we download from archive.debian.org?
