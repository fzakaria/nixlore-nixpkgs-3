From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updates for libvirt and friends
Date: Sat, 21 Feb 2015 06:57:06 +0000
Message-ID: <6416.c75359517@nixpkgs.nixlore.dev>
In-Reply-To: <6416@nixpkgs.nixlore.dev>
References: <6416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6416#issuecomment-75359517
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some of the python interpreters don't provide a binary or alias 'python', that was causing the failures, fixed that. Also rebased.

Should be mergeable now.
