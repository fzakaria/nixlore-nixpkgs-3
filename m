From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Tue, 18 Sep 2018 06:28:12 +0000
Message-ID: <45637.c422270841@nixpkgs.nixlore.dev>
In-Reply-To: <45637@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#issuecomment-422270841
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be merged like this? This now only changes the `abort`s that should've been `throw`s from the beginning.
