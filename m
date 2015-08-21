From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mobile broadband in KDE 5 Connection Editor
Date: Fri, 21 Aug 2015 18:22:28 +0000
Message-ID: <9389.c133521960@nixpkgs.nixlore.dev>
In-Reply-To: <9389@nixpkgs.nixlore.dev>
References: <9389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9389#issuecomment-133521960
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's possible to open the connection editor from a terminal, that may show debugging output. If not, another way to get debugging output is to run `tail -f $HOME/.xsession-errors` in a terminal and then trigger the problem.
