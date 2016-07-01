From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] travis: split build into matrix of 3
Date: Fri, 01 Jul 2016 13:25:00 +0000
Message-ID: <16563.c229945765@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-229945765
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if we still get as many errors as we do now in Linux and OSX builds we could make the "nox-review pr" part optional because there's about a 50% chance the Travis build will just run out of space.
