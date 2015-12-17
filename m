From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the mime database generation
Date: Thu, 17 Dec 2015 13:57:32 +0000
Message-ID: <11785.c165458981@nixpkgs.nixlore.dev>
In-Reply-To: <11785@nixpkgs.nixlore.dev>
References: <11785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11785#issuecomment-165458981
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the command is supposed only to update/create `share/mime/mime.cache`, but I only re-skimmed the man page and specs ATM. This PR certainly seems an improvement. It can still happen e.g. that `share/mime` is a symlink, but that seems a seldom case.
