From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Graphite
Date: Fri, 25 Aug 2017 05:24:27 +0000
Message-ID: <28297.c324826855@nixpkgs.nixlore.dev>
In-Reply-To: <28297@nixpkgs.nixlore.dev>
References: <28297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28297#issuecomment-324826855
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh:

* graphite_web now uses just django and django_tagging
* django is overridden in the pythonPackages that is used in the service

This means the 'stock' pythonPackages.graphite_web doesn't build, since it relies on Django 1.8. Is that expected?
