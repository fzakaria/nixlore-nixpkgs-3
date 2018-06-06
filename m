From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Wed, 06 Jun 2018 02:18:09 +0000
Message-ID: <41261.c394918323@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-394918323
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying, I think I will revert the changes aiming at providing `mn` as a python application since the toPythonApplication seems buggy in that specific case and I would like this to be merged.  `mn` application can be added afterwards. I will pickup your wrapping of `mn`.
I don't know much about the tests vms, I use mininet via nixops.
