From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Make config an attribute set
Date: Wed, 09 Nov 2016 07:46:51 +0000
Message-ID: <20218.c259352260@nixpkgs.nixlore.dev>
In-Reply-To: <20218@nixpkgs.nixlore.dev>
References: <20218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20218#issuecomment-259352260
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before, when you had multiple modules adding a certain option to the config it put it in multiple times and used the last one.

Can you please share a concrete example of how this could happen? I understand it's a theoretical possibility, but I don't see that happening in practice and I don't quite see how the attribute set approach helps avoiding that issue.
