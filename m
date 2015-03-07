From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix hibernation
Date: Sat, 07 Mar 2015 08:57:13 +0000
Message-ID: <6675.c77680237@nixpkgs.nixlore.dev>
In-Reply-To: <6675@nixpkgs.nixlore.dev>
References: <6675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6675#issuecomment-77680237
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @abbradar! I've tested by having no resumeDevice set, it correctly used my swap partition and resumed successfully. I also tested by setting resumeDevice to /dev/sdb3 and /dev/disk/by-uuid/blah-blah ... and in all cases it works correctly for me. :beers:
