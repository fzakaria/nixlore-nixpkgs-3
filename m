From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: add fig
Date: Thu, 27 Nov 2014 12:39:11 +0000
Message-ID: <5151.c64785432@nixpkgs.nixlore.dev>
In-Reply-To: <5151@nixpkgs.nixlore.dev>
References: <5151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5151#issuecomment-64785432
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python 2.7 version works great, but the pypy one fails to start with "No module named pkg_resources". Since this is a command-line tool, maybe leave only py27 active?

Also, why the overrides ?
