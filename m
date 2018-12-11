From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Tue, 11 Dec 2018 11:09:58 +0000
Message-ID: <51842.c446164700@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-446164700
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cross-build existed already before but was just broken. `buildRubyGems` will be more complex since we would need something like https://github.com/rake-compiler/rake-compiler
