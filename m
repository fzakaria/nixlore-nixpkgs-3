From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Mon, 18 May 2020 18:05:48 +0000
Message-ID: <87979.c630347730@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-630347730
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution (proposal): Use a package set (`sway-contrib`) limited to all relevant tools from https://github.com/swaywm/sway/tree/master/contrib (i.e. `sway-contrib.grimshot`, etc.)

Is someone against this or did I miss something?
