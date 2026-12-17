From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apache-orc: enable strictDeps, structuredAttrs, clean up, add cmakeConfigModules
Date: Thu, 17 Dec 2026 12:30:26 +0000
Message-ID: <603380.c7805982948@nixpkgs.nixlore.dev>
In-Reply-To: <603380@nixpkgs.nixlore.dev>
References: <603380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603380#issuecomment-7805982948
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to work for most of the third party packages, but zlib is still causing issues. It also doesn't solve the test issue with the cmake modules in the output.
I don't have a particular interest in this package other than it being a dependency of `arrow-cpp`, so I can also drop the last two commits and just do the bare-bones strictDeps/structuredAttrs migration.
