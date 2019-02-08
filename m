From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lguf-brightness: Init at 2018-02-07
Date: Fri, 08 Feb 2019 15:21:52 +0000
Message-ID: <55406.c461837426@nixpkgs.nixlore.dev>
In-Reply-To: <55406@nixpkgs.nixlore.dev>
References: <55406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55406#issuecomment-461837426
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis When I try executing this binary, I only get a new prompt and the status returned from last executed command is `255`. Is this the expected behavior when not having that fancy piece of monitor as it's supposed to be used with?

I would believe that it is but it's not saying that much if I append either `--help` or `--version` either, it just returns 255 as status.
