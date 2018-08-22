From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] imagemagick: disable ghostscript vector formats
Date: Wed, 22 Aug 2018 10:44:58 +0000
Message-ID: <45457.c414990816@nixpkgs.nixlore.dev>
In-Reply-To: <45457@nixpkgs.nixlore.dev>
References: <45457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45457#issuecomment-414990816
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for example, GIMP uses libgs.so

OK, this makes it a bigger problem.
The quick work around for imagemagick could also be generating two derivations. One would then be called `*-trusted` and has the policy patch disabled.
