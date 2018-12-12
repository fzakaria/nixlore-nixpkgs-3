From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a derefPath function that copies a path to the store
Date: Wed, 12 Dec 2018 17:17:07 +0000
Message-ID: <37730.c446668619@nixpkgs.nixlore.dev>
In-Reply-To: <37730@nixpkgs.nixlore.dev>
References: <37730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37730#issuecomment-446668619
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Something like `builtins.path { ...; resolveSymlinks = true; }`.
