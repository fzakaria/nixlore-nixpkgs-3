From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Sat, 19 Dec 2026 19:06:37 +0000
Message-ID: <603305.c7873017876@nixpkgs.nixlore.dev>
In-Reply-To: <603305@nixpkgs.nixlore.dev>
References: <603305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603305#issuecomment-7873017876
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I implemented that idea. I'm fairly sure it's solid. `nixpkgs-review` didn't find any packages requiring a rebuild, so it shouldn't have any impact within nixpkgs.
