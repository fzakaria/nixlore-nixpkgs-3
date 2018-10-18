From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 18 Oct 2018 21:08:04 +0000
Message-ID: <46534.c431163855@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-431163855
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think they like the case-insensativity thing. I'm not the first to propose. They are fine with the other build system changes, however. I just need to complete that process.

Ok makes sense. Annoyingly the case-insensitivity thing is the hardest to maintain in the future. It might be worth it to turn it into a sed expression so it doesn't get broken with unrelated changes to glibc.
