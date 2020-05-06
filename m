From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jshon: 20160111.2 -> 20170302 + musl build
Date: Wed, 06 May 2020 19:24:33 +0000
Message-ID: <87109.c624842259@nixpkgs.nixlore.dev>
In-Reply-To: <87109@nixpkgs.nixlore.dev>
References: <87109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87109#issuecomment-624842259
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new version with the upstream patch.

While changing this I noticed that the "null termination" patch was never working, because `patches` and `patchPhase` where used at the same time.
