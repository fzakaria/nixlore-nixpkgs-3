From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: build info manual
Date: Sun, 28 Feb 2016 20:51:18 +0000
Message-ID: <13527.c189943444@nixpkgs.nixlore.dev>
In-Reply-To: <13527@nixpkgs.nixlore.dev>
References: <13527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13527#issuecomment-189943444
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's how we tend to build packages now &ndash; with info pages in a separate output (i.e. separate nix store directory). In this case it's rather small, but I picked it as it is, with separate info.
