From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix thumbnails generation in nautilus
Date: Fri, 22 Feb 2019 12:07:55 +0000
Message-ID: <56188.c466375474@nixpkgs.nixlore.dev>
In-Reply-To: <56188@nixpkgs.nixlore.dev>
References: <56188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56188#issuecomment-466375474
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK.  If I understand it right, the best approach might be to build this tiny tool separately make it depend on the set of thumbnailers, but that would probably be too complex and I don't see a significant issue in `/run/current-system/bin`; the worst are probably around restrictions of direct running without installation.
