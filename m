From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Mon, 24 Apr 2017 17:23:59 +0000
Message-ID: <25185.c296756695@nixpkgs.nixlore.dev>
In-Reply-To: <25185@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#issuecomment-296756695
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  This PR was split from [https://github.com/NixOS/nixpkgs/pull/24944](), which might provide more context.

Currently, `nox-review wip --against master` chokes on it, since `nixpkgs` includes some problematic attribute names, which this change pulls in.  See #25074 and NixOS/nix#1342 for the discussions.

I'm not sure how that will end up.
