From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 20:04:24 +0000
Message-ID: <30219.c335034087@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335034087
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ng-0, thanks for raising this issue and the detailed explanation. To get the ball rolling, I set out: https://github.com/NixOS/nixpkgs/pull/30233. I think the only thing missing is to test it (unfortunately I don't even have time today to verify it builds).

As a side note, I'm curious: how do you inspect the builds? Do you use some sort of automation? It gives me a lot of confidence to hear someone is doing that!
