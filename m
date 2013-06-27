From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: update to version 7.31.0
Date: Thu, 27 Jun 2013 16:11:44 +0000
Message-ID: <678.c20134530@nixpkgs.nixlore.dev>
In-Reply-To: <678@nixpkgs.nixlore.dev>
References: <678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/678#issuecomment-20134530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how this bootstrapping files are related to cross-compiling :-) It's used just to fetch a few files needed to build stdenv, so we don't really need to update it often.
