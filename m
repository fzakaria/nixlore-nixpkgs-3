From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 4.0.5 -> 4.0.7
Date: Fri, 14 Dec 2018 13:53:50 +0000
Message-ID: <52042.c447331932@nixpkgs.nixlore.dev>
In-Reply-To: <52042@nixpkgs.nixlore.dev>
References: <52042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52042#issuecomment-447331932
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Keeping 3rd party dependencies for FreeCAD up to date

As far as I can see, gmsh is not an input of freecad. 

When I tried to test the GUI it complains that it can not find opencascade (which is not an input of gmsh). Is there maybe a dependency not properly defined?
