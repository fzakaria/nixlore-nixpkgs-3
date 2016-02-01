From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] closure-size: move ncurses utilities to $out
Date: Mon, 01 Feb 2016 17:09:05 +0000
Message-ID: <12746.c178072361@nixpkgs.nixlore.dev>
In-Reply-To: <12746@nixpkgs.nixlore.dev>
References: <12746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12746#issuecomment-178072361
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I agree about `bin/tabs`. What is the difference between `out` and `lib` currently? I get cyclic references when I put the binaries into `out`; can I combine both `bin` and `lib` into out?
