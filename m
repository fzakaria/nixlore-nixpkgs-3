From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: 1.23.0 -> 1.24.0
Date: Tue, 21 Jun 2016 00:08:13 +0000
Message-ID: <16362.c227306023@nixpkgs.nixlore.dev>
In-Reply-To: <16362@nixpkgs.nixlore.dev>
References: <16362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16362#issuecomment-227306023
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @romildo 
- rebased changes to move `autoreconfHook` to `nativeBuildInputs`
- also added an upstream patch for fixing the OSX build
