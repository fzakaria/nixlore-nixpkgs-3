From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Tue, 13 Nov 2018 16:23:36 +0000
Message-ID: <50042.c438332916@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-438332916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/50316 is an alternative approach. Disabling negative caches for host lookups could solve some issues we currently have with nscd.
