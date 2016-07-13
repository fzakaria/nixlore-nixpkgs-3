From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.9.0 -> 1.10.0
Date: Wed, 13 Jul 2016 14:32:50 +0000
Message-ID: <16920.c232373929@nixpkgs.nixlore.dev>
In-Reply-To: <16920@nixpkgs.nixlore.dev>
References: <16920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16920#issuecomment-232373929
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch I think that's it. Cargo works, `rustRegistry` is updated, the only thing left is wait for your guys' feedback and squashing the commits. The latter shouldn't trigger a rebuild anymore.

Note that I just force-pushed the branch after rebasing against latest master.
