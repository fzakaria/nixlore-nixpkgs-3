From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wrap k3b with PATH to required tools
Date: Sat, 05 Apr 2014 19:58:36 +0000
Message-ID: <2039.c39649175@nixpkgs.nixlore.dev>
In-Reply-To: <2039@nixpkgs.nixlore.dev>
References: <2039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2039#issuecomment-39649175
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra realtime scheduling? I ended up reverting this as I had thought it was only partially broken at runtime (I only build-tested), but @ttuegel informed me it's completely broken.
