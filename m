From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add latest libssh2
Date: Wed, 08 May 2013 20:02:52 +0000
Message-ID: <510.c17630191@nixpkgs.nixlore.dev>
In-Reply-To: <510@nixpkgs.nixlore.dev>
References: <510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510#issuecomment-17630191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That changes stdenv through curl, doesn't it?

EDIT: I got corrected, stdenv doesn't depend on curl (except for fixed-output derivations). Many packages still do, but that's not really a problem.
