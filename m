From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically link OS X applications to ~/Applications
Date: Thu, 23 Jun 2016 14:07:34 +0000
Message-ID: <16455.c228061221@nixpkgs.nixlore.dev>
In-Reply-To: <16455@nixpkgs.nixlore.dev>
References: <16455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16455#issuecomment-228061221
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't noticed the addition of `iterm2`, but IMHO such packages don't belong in Nixpkgs, which is intended as a source-based distribution and certainly not as a distribution mechanism for binary `.app` files.
