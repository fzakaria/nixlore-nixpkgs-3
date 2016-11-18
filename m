From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add fetchSubmodules option
Date: Fri, 18 Nov 2016 17:14:27 +0000
Message-ID: <20518.c261587184@nixpkgs.nixlore.dev>
In-Reply-To: <20518@nixpkgs.nixlore.dev>
References: <20518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20518#issuecomment-261587184
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I'm not super opposed to this version, but there are a few large git repos that I currently fetch via `fetchFromGitHub` and then manually plug submodules into. I could keep doing that with `fetchSubmodules = false` of course, but I'd prefer the recursive `fetchzip` implementation if not too much work.
