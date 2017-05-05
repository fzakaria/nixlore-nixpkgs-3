From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: fix gnome printing dialog crash
Date: Fri, 05 May 2017 16:10:01 +0000
Message-ID: <25518.c299507160@nixpkgs.nixlore.dev>
In-Reply-To: <25518@nixpkgs.nixlore.dev>
References: <25518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25518#issuecomment-299507160
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat yeah I actually don't know if my change is necessary on master because I was building off of the most recent nixpkgs unstable that passed in hydra, since I didn't want to rebuild everything locally.  We can definitely hold off on this PR until your changes are live and I can test it in various ways.
