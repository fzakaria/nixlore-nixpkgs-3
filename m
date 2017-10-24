From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to prevent a requireFile derivation from being garbage-collected?
Date: Tue, 24 Oct 2017 19:36:46 +0000
Message-ID: <30609.c339106524@nixpkgs.nixlore.dev>
In-Reply-To: <30609@nixpkgs.nixlore.dev>
References: <30609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30609#issuecomment-339106524
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, certainly not all. But I don't think thats the same: requireFile requires manual intervention, while most other build-time dependencies do not.

As a workaround I could add a `keepSource` option to the package, which would then just write the path of the source in a file in the out directory. Would that be accepted in the nixpkgs repo?
