From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minuet: Fix build
Date: Fri, 04 Jan 2019 11:06:20 +0000
Message-ID: <53391.c451415576@nixpkgs.nixlore.dev>
In-Reply-To: <53391@nixpkgs.nixlore.dev>
References: <53391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53391#issuecomment-451415576
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch we have the same problem with `/bin/qmlcachegen` here coming from a broken cmake file. This is the build error:
https://gist.github.com/d20df372666433095916a6e876b4ec60
