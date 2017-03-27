From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitmap fonts renamed with FreeType 2.7 update
Date: Mon, 27 Mar 2017 14:28:08 +0000
Message-ID: <24377.c289470502@nixpkgs.nixlore.dev>
In-Reply-To: <24377@nixpkgs.nixlore.dev>
References: <24377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24377#issuecomment-289470502
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of `FC_DEBUG=1 fc-match gohufont` shows that `DejaVu Sans` is being substituted, i.e. the font cannot be found on your system. Can you find it in the output of `fc-list`? That will show both the file and the FreeType name of the font. It is possible that the FreeType name changed. (FreeType 2.7 changed how some bitmap fonts are named.)
