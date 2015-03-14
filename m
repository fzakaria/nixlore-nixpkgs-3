From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fully declarative modules
Date: Sat, 14 Mar 2015 01:04:52 +0000
Message-ID: <2563.c79623779@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563#issuecomment-79623779
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pull-request #6794 is taking over the work made on #2540 , which is included by these changes. This pull-request was only for the the work done in commit 084a017, which sounds like adding some complexity for a small benefit which is yet to be seen.

I do not think the module system is changing that frequently to require something which include a specific version of it.  I understand the need for using a different of `nixpkgs`, but this is orthogonal to the version used for the evaluation of the module system, especially since the `pkgs` argument is computed based on the expressions which are in the module / submodule.
