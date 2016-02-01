From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] closure-size: move ncurses utilities to $out
Date: Mon, 01 Feb 2016 16:46:49 +0000
Message-ID: <12746.c178062863@nixpkgs.nixlore.dev>
In-Reply-To: <12746@nixpkgs.nixlore.dev>
References: <12746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12746#issuecomment-178062863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, maybe these binaries aren't worth splitting into another output. They use just 56 kB (by `du`) which is rather negligible wrt. > 5 MB of $out on which the libs depend (terminfo stuff).
