From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qualia: init at 1.0.0
Date: Sat, 07 Jan 2017 19:39:07 +0000
Message-ID: <21740.c271105079@nixpkgs.nixlore.dev>
In-Reply-To: <21740@nixpkgs.nixlore.dev>
References: <21740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21740#issuecomment-271105079
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, I misunderstood you. I've moved it to tools/text following the logic that it is similar in scope of use to things like diffutils that already live there. The tool conditionally adds/removes commented sections from eg. dotfiles based on certain predicates.
