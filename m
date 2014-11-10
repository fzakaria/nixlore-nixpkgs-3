From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use "fetchpatch" instead of a patch file.
Date: Mon, 10 Nov 2014 11:03:34 +0000
Message-ID: <4919.c62369797@nixpkgs.nixlore.dev>
In-Reply-To: <4919@nixpkgs.nixlore.dev>
References: <4919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4919#issuecomment-62369797
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also why use fetchpatch instead of a local patch. The day the patch becomes unavailable the build will fail. `relrod/wreq` is a fork.
