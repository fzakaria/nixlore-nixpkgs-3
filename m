From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove useless dont_clobber_environment.patch for Godot
Date: Sat, 19 Oct 2019 12:36:36 +0000
Message-ID: <66349.c544139235@nixpkgs.nixlore.dev>
In-Reply-To: <66349@nixpkgs.nixlore.dev>
References: <66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66349#issuecomment-544139235
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious as to why you think it breaks the build. This package has of course passed tests!

What I mean by "break", is that like any patch, if the original file is changed upstream, the patch might fail to be applied which is the case with the master branch of godot.
