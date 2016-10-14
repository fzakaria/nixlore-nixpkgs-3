From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Fri, 14 Oct 2016 19:41:40 +0000
Message-ID: <18973.c253901167@nixpkgs.nixlore.dev>
In-Reply-To: <18973@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#issuecomment-253901167
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased your pull request against master: https://github.com/Mic92/nixpkgs/commit/65545d9c831d5b592f86438f5cee9d00d124287b
and inlined service definition at the top, because they were only used once now.
Also defining `syncthing-resume` inside your module seems unnecessary because it provides the same content as the upstream variant.
