From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-mpv-shim user service
Date: Fri, 30 Apr 2021 18:09:38 +0000
Message-ID: <84752.c830270854@nixpkgs.nixlore.dev>
In-Reply-To: <84752@nixpkgs.nixlore.dev>
References: <84752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84752#issuecomment-830270854
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be nice to have and I have a similar locally defined service right now. I'm also not very familiar with this area, but I've been using `wantedBy = [ "graphical-session.target" ]` and it seems to start automatically with no problems.
