From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootloop after corrupt suspend without ability to rollback to prev. gen
Date: Thu, 30 May 2019 06:30:27 +0000
Message-ID: <42750.c497220663@nixpkgs.nixlore.dev>
In-Reply-To: <42750@nixpkgs.nixlore.dev>
References: <42750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42750#issuecomment-497220663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, there's still no detection whether the chosen generation is the same as the one that created the image.
