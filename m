From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable soft real time for gnome shell
Date: Sat, 19 Oct 2019 15:55:18 +0000
Message-ID: <71390.c544164100@nixpkgs.nixlore.dev>
In-Reply-To: <71390@nixpkgs.nixlore.dev>
References: <71390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71390#issuecomment-544164100
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note we could simplify the drop-inheritable patch, as there's a bunch of stuff we don't really need to support (eg. having a meson option, and ifdefs in the code etc.).
