From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.hpack: fix build
Date: Tue, 19 Mar 2019 21:08:11 +0000
Message-ID: <57808.c474585084@nixpkgs.nixlore.dev>
In-Reply-To: <57808@nixpkgs.nixlore.dev>
References: <57808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57808#issuecomment-474585084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems like hpack builds just fine when no particular locale is set. So I'm removing that.
