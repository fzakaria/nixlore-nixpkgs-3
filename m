From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Thu, 01 Nov 2018 10:03:14 +0000
Message-ID: <48378.c434992409@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434992409
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, makes sense -- the option defaults to false and setting it to false again shouldn't change anything, and probably shouldn't depend on ZFS :)
