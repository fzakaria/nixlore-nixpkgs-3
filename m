From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siunitx in latex is broken
Date: Mon, 20 Jun 2016 19:18:58 +0000
Message-ID: <16366.c227241610@nixpkgs.nixlore.dev>
In-Reply-To: <16366@nixpkgs.nixlore.dev>
References: <16366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16366#issuecomment-227241610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced by 7abe192b05eea, and reverting that fixes the problem for me; e.g. it works on 16.03. I [was apprehensive](https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-218441989) when the commit was done but I don't have a real solution.
