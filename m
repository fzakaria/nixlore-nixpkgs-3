From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.dash*: bump
Date: Mon, 02 Mar 2020 17:50:35 +0000
Message-ID: <81489.c593529537@nixpkgs.nixlore.dev>
In-Reply-To: <81489@nixpkgs.nixlore.dev>
References: <81489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81489#issuecomment-593529537
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @jonringer for taking this on!
> 
> Dash is the main package that users usually install via pip. In turns it installs all the other dependencies that it strictly depends on (https://github.com/plotly/dash/blob/v1.9.1/requires-install.txt). Therefore one has to bump the entire package set whenever a new version of Dash comes out.

Yep, that's what I determined as well, :)
