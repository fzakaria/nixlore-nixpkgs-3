From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valgrind's memcheck reporting many false positives
Date: Fri, 19 May 2017 13:16:46 +0000
Message-ID: <25917.c302699974@nixpkgs.nixlore.dev>
In-Reply-To: <25917@nixpkgs.nixlore.dev>
References: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917#issuecomment-302699974
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington @vcunat thoughts on how to deal with this? It makes valgrind practically unusable for GUI applications, but fixing that, as mentioned in 6437b21, introduces new mass-rebuild chains.
