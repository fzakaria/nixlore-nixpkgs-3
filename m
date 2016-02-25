From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux-samus
Date: Thu, 25 Feb 2016 19:31:31 +0000
Message-ID: <12576.c188942964@nixpkgs.nixlore.dev>
In-Reply-To: <12576@nixpkgs.nixlore.dev>
References: <12576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12576#issuecomment-188942964
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound is enabled in raphael's repo, but not in this PR. if you enable it in this PR, you get build errors. I  suspect that there is some kernel config that needs to be fixed first, but I haven't had a chance to figure out how to diff raphael's kernel config against the nixos config.
