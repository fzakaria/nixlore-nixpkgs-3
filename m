From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] imagemagick: disable ghostscript vector formats
Date: Wed, 22 Aug 2018 19:34:11 +0000
Message-ID: <45457.c415152852@nixpkgs.nixlore.dev>
In-Reply-To: <45457@nixpkgs.nixlore.dev>
References: <45457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45457#issuecomment-415152852
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about feasibility of Ghostscript sandboxing with libgs, but I do think that with Nix dependency model the change in this PR is not very useful in practice.
