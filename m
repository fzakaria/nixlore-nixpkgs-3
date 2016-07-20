From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR19: init at 19.0.2
Date: Wed, 20 Jul 2016 19:14:49 +0000
Message-ID: <17123.c234051935@nixpkgs.nixlore.dev>
In-Reply-To: <17123@nixpkgs.nixlore.dev>
References: <17123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17123#issuecomment-234051935
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several big projects that still use 17, so I think we ought to keep it around. Maybe it should be updated like @binarin's R18. Or better yet, maybe that could be generalized into an Erlang-Nix-package-generating function. The diff of R18.nix and R19.nix is quite small.
