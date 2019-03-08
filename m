From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: Fix quoting of log level
Date: Fri, 08 Mar 2019 00:27:48 +0000
Message-ID: <57020.c470756156@nixpkgs.nixlore.dev>
In-Reply-To: <57020@nixpkgs.nixlore.dev>
References: <57020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57020#issuecomment-470756156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, there's `lib.escapeShellArg` you could've used instead, which also escapes `'` properly
