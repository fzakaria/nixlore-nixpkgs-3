From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: embed path to mesa (libGL) in Qt mkspecs file
Date: Sat, 29 Aug 2015 14:32:47 +0000
Message-ID: <9524.c135992046@nixpkgs.nixlore.dev>
In-Reply-To: <9524@nixpkgs.nixlore.dev>
References: <9524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9524#issuecomment-135992046
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you do this with a `sed` script instead of a patch? I think that's less likely to break between versions. Would it be worthwhile to set any other library paths is the mkspecs file? Do we need to do anything on non-Linux platforms?
