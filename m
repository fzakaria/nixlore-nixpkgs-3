From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.6 applications SIGSEGV at start
Date: Wed, 15 Jun 2016 19:58:14 +0000
Message-ID: <16255.c226302045@nixpkgs.nixlore.dev>
In-Reply-To: <16255@nixpkgs.nixlore.dev>
References: <16255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16255#issuecomment-226302045
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem fixed for me by nix-env -u --leq the package that was still using 5.6.0. thanks for the help
