From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Fri, 17 Jan 2020 21:30:23 +0000
Message-ID: <66528.c575802201@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-575802201
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last batch of commits aims to remove gcc5 as this relies on headers that were removed in glibc 2.28 (like `<sys/ustat.h>`). Not sure what others think of this, but I guess that some of those can be cherry-picked directly to master to reduce the diff here :)
