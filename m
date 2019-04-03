From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycdio fails to build with due to missing swig?
Date: Wed, 03 Apr 2019 15:50:09 +0000
Message-ID: <58809.c479548315@nixpkgs.nixlore.dev>
In-Reply-To: <58809@nixpkgs.nixlore.dev>
References: <58809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58809#issuecomment-479548315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to be in `nativeBuildInputs` because of https://github.com/NixOS/nixpkgs/pull/54182.
