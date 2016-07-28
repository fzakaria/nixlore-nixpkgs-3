From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Verify that configuration is syntactically correct
Date: Thu, 28 Jul 2016 12:50:31 +0000
Message-ID: <17208.c235884856@nixpkgs.nixlore.dev>
In-Reply-To: <17208@nixpkgs.nixlore.dev>
References: <17208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17208#issuecomment-235884856
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I have done works (if only for the fact that the test isn't perfect). By making the derivation that puts the config in the store fail, we make the whole build fail, which prevents switching.

Outside of the syntax test being imperfect due to nginx trying to load SSL files in a syntax test..., what's the problem with my approach ?
