From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgi: Fix cairo bindings search path
Date: Sun, 04 Feb 2018 09:57:13 +0000
Message-ID: <34584.c362894978@nixpkgs.nixlore.dev>
In-Reply-To: <34584@nixpkgs.nixlore.dev>
References: <34584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34584#issuecomment-362894978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any suggestions how to make this change nicely? I feel like dropping a patch file into pkgs/top-level is not a good idea.

It would be best if this or similar fix is acceptable/accepted upstream, and in the meantime we can e.g. apply `fetchpatch` from the pull request.
