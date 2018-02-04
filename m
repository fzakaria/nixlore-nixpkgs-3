From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Remove $LD_LIBRARY_PATH handling
Date: Sun, 04 Feb 2018 09:06:54 +0000
Message-ID: <34259.c362891947@nixpkgs.nixlore.dev>
In-Reply-To: <34259@nixpkgs.nixlore.dev>
References: <34259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34259#issuecomment-362891947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also work to keep the build-time `LD_LIBRARY_PATH`, though if you find a cleaner way...
