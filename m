From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLParser: Work around cross-compilation regression
Date: Sat, 07 Dec 2019 18:44:55 +0000
Message-ID: <75132.c562876123@nixpkgs.nixlore.dev>
In-Reply-To: <75132@nixpkgs.nixlore.dev>
References: <75132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75132#issuecomment-562876123
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be best if we can go forward with the update. Though I would prefer not using a workaround and fixing the upstream software, but the issue is way above my knowledge on how to fix upstream. Additionally, it seems that the implementation of `CheckLib.pm` (a bundled-in external component) is likely to blame and likely needs a revamp.
