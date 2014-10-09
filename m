From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flexget: Bump version to 1.2.201
Date: Thu, 09 Oct 2014 23:48:48 +0000
Message-ID: <4421.c58595268@nixpkgs.nixlore.dev>
In-Reply-To: <4421@nixpkgs.nixlore.dev>
References: <4421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4421#issuecomment-58595268
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I should be using dateutils 1.5 anyway, because flexget is python 2.x only.

@iElectric 
A question regarding dateutils, shouldn't nixpkgs be using 1.5 for all python 2.x packages and 2.3 for all python 3.x packages? This is the use suggested by the upstream: http://labix.org/python-dateutil
