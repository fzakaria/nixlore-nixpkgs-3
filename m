From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 30
Date: Sat, 09 Dec 2017 10:38:03 +0000
Message-ID: <32459.c350448419@nixpkgs.nixlore.dev>
In-Reply-To: <32459@nixpkgs.nixlore.dev>
References: <32459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32459#issuecomment-350448419
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gstreamer: the -plugins-bad from 0.10 is a really bad package... I would just phase it out, marking it as insecure for now.  Any better ideas?
