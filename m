From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: remove extraneous output from JSON
Date: Mon, 04 Jul 2016 12:22:12 +0000
Message-ID: <16701.c230278323@nixpkgs.nixlore.dev>
In-Reply-To: <16701@nixpkgs.nixlore.dev>
References: <16701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16701#issuecomment-230278323
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, I doubt it was intentional to print the "pushd" directory in the first place. Maybe just redirect to /dev/null to restore previous behaviour?
