From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 17:07:39 +0000
Message-ID: <2020.c38710969@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38710969
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 We definitely do _not_ want `useInfinality=false` by default. The Infinality patches are disabled at runtime unless you set Infinality's environment variables and enable Infinality in Fontconfig. Now, we really need to decouple fontconfig-infinality from freetype-infinality, which I am working on a patch to do, but that's a separate issue.
