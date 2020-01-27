From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rebar3: restore rebar3-nix-bootstrap path
Date: Mon, 27 Jan 2020 13:34:04 +0000
Message-ID: <78418.c578748399@nixpkgs.nixlore.dev>
In-Reply-To: <78418@nixpkgs.nixlore.dev>
References: <78418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78418#issuecomment-578748399
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

He is right, the problematic line is https://github.com/NixOS/nixpkgs/pull/71393/files#diff-177ea02978ffc72f964033695c5e023eL8

It may make more sense to revert that line change. Would you mind @yorickvP ? instead of hardcoding a path ?

Long term we probably need to rethink how this work, but one thing at a time.
