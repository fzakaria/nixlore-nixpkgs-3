From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: Fix the license (unfree)
Date: Mon, 13 Apr 2020 09:43:37 +0000
Message-ID: <85084.c612831531@nixpkgs.nixlore.dev>
In-Reply-To: <85084@nixpkgs.nixlore.dev>
References: <85084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85084#issuecomment-612831531
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, are we certain that applies to the things distributed in the derivation and not just the things that are downloaded after accepting the license? (IIRC the build is fairly significant, so if it's to keep the core build free that would be optimal).
