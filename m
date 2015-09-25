From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Fri, 25 Sep 2015 15:26:07 +0000
Message-ID: <287.c143251783@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-143251783
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thank you for a great work! 
Is it possible to have a separate derivation for compiled formats? Using different customized texlive in default.nix for a number of tex projects with different packages (e.g. presentations, thesis, papers) but with the same  set of engines results in a lot of texlive-combined-2015 derivations, 8+Mb each.
