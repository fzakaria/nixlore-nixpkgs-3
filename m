From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-4.3-p46 -> bash-4.3-p48
Date: Wed, 04 Jan 2017 22:18:36 +0000
Message-ID: <21659.c270503500@nixpkgs.nixlore.dev>
In-Reply-To: <21659@nixpkgs.nixlore.dev>
References: <21659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21659#issuecomment-270503500
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the one with big rebuild, but vulnerabilities seem aimed at interactive bash and we default to 4.4 for that, and that branch has no patches for these problems in the [upstream list](http://ftp.gnu.org/gnu/bash/bash-4.4-patches/) yet.
