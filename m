From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.23.0 -> 0.26.0
Date: Tue, 02 Feb 2016 12:47:56 +0000
Message-ID: <12572.c178556301@nixpkgs.nixlore.dev>
In-Reply-To: <12572@nixpkgs.nixlore.dev>
References: <12572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12572#issuecomment-178556301
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't matter that it is on Travis. It's just a Nix problem. Nix sets `$HOME`to be a directory that doesn't exist. So you need to convince maven to keep its cache somewhere else. (probably in `$tmp`)
