From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sat, 30 Jan 2021 20:07:33 +0000
Message-ID: <85039.c770273426@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-770273426
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for just `nixos/rasdaemon`, i think just some minor cleanup to get the tests out of the branch
and i'd have to switch it to `lib` instead of using `stdenv.lib`
(and i've got a local change to github for the source since there was an outage at infradead at some point)

for the tests, i'm not sure, i'll see about that
