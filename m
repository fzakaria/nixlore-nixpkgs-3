From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: add package and service to nixos
Date: Wed, 02 Mar 2016 15:34:16 +0000
Message-ID: <13412.c191289375@nixpkgs.nixlore.dev>
In-Reply-To: <13412@nixpkgs.nixlore.dev>
References: <13412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13412#issuecomment-191289375
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried `enableParallelBuilding`? I ask because I got lazy to wait till the build finishes and enabled this for me locally -- it looks fine, so unless you have tested it and got race conditions I can merge it with the option enabled.
