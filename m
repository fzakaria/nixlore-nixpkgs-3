From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Gnome 3.34.1 staging
Date: Thu, 17 Oct 2019 15:47:20 +0000
Message-ID: <71022.c543238069@nixpkgs.nixlore.dev>
In-Reply-To: <71022@nixpkgs.nixlore.dev>
References: <71022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71022#issuecomment-543238069
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib` fails to build on darwin. Disabling docs makes it build https://github.com/NixOS/nixpkgs/pull/71289, looking at the commits in `glib-2.62.1`, which aren't many, I'd hazard a guess that the newer `gtk-doc` is causing the issue.
