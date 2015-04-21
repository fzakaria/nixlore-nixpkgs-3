From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Tue, 21 Apr 2015 13:27:10 +0000
Message-ID: <7431.c94793344@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94793344
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To stem the tide of bug reports: yes, the packages generated this way become outdated too quickly. As explained above, I am abandoning elpa2nix. I think we should generate packages based on MELPA's recipes. I intend to work on that in the near future, but I am not working on it at this time. The Emacs wrapper is still useful, though, and I will push it to master when I figure out some byte-compiling issues.
