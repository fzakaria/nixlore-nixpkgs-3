From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mktexpk: Cannot find mktex.opt; check your installation
Date: Thu, 09 Jun 2016 12:43:22 +0000
Message-ID: <16088.c224883081@nixpkgs.nixlore.dev>
In-Reply-To: <16088@nixpkgs.nixlore.dev>
References: <16088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16088#issuecomment-224883081
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution was to remove the entire `\lstset{}` configuration for the `listings` package in the document. :cry:
