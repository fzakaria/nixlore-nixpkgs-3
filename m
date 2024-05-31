From: "orangci" <orangci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Browse Network Shares in Thunar
Date: Fri, 31 May 2024 06:24:39 +0000
Message-ID: <22064.c2141312085@nixpkgs.nixlore.dev>
In-Reply-To: <22064@nixpkgs.nixlore.dev>
References: <22064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22064#issuecomment-2141312085
X-GitHub-Login: orangci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Still an issue.~~
Doing:
`services.gvfs.enable`
Fixes the problem.
