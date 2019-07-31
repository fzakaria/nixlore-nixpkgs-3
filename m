From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/undervolt: fixes ExecStart formatting
Date: Wed, 31 Jul 2019 07:55:48 +0000
Message-ID: <63777.c516740503@nixpkgs.nixlore.dev>
In-Reply-To: <63777@nixpkgs.nixlore.dev>
References: <63777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63777#issuecomment-516740503
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I think I'll experiment with writing a combinator that we can use to compose `ExecStart` lines in a more principled way than manually checking for nulls and combining strings.
