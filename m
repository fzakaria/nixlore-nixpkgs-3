From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Thu, 22 Sep 2016 08:47:31 +0000
Message-ID: <18837.c248845287@nixpkgs.nixlore.dev>
In-Reply-To: <18837@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#issuecomment-248845287
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first time writing nixpkgs. All feedback wellcome.

I wasn't sure what to base this PR on, I used 16.03 now, since that's what I'm running on my system now but I can rebase it too.

Also wanted to add `checkPhase` to libpointmatcher but doesn't use a make target but gtest script. Would that go into the pre- or the postHook?
