From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gup: new package
Date: Fri, 04 Sep 2015 08:27:05 +0000
Message-ID: <9653.c137677340@nixpkgs.nixlore.dev>
In-Reply-To: <9653@nixpkgs.nixlore.dev>
References: <9653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9653#issuecomment-137677340
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like that didn't work (travis failed) because `nix-env -q` doesn't have enough metadata without downloading and importing the upstream nix expression. Any advice?
