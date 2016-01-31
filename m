From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Sonata music player (MPD client)
Date: Sun, 31 Jan 2016 14:32:03 +0000
Message-ID: <12720.c177512602@nixpkgs.nixlore.dev>
In-Reply-To: <12720@nixpkgs.nixlore.dev>
References: <12720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12720#issuecomment-177512602
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @multani, the first 2 patches are more due to the "unique" nature of NixOS than any problem with Sonata.

The 3rd, a fix for multani/sonata#41 relates to v1.7a2 which is earlier than the merge.

We can take any revision from GitHub, but I think a tagged version is best. Is it possible to make a new tag of a suitable revision for packaging? Ideally that tag would have the fix for multani/sonata#41 as well as the gtk.TextView segfault fix.

Cheers
