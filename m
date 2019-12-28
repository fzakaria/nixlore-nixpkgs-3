From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add locations option to virtualHosts
Date: Sat, 28 Dec 2019 22:27:34 +0000
Message-ID: <76583.c569455875@nixpkgs.nixlore.dev>
In-Reply-To: <76583@nixpkgs.nixlore.dev>
References: <76583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76583#issuecomment-569455875
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm part of the problem I'm trying to solve is making directories and locations able to merge. The `httpd` already has a list of directories. Once you declare a directory in a list it can't be accessed and modified, or merged with something else.
