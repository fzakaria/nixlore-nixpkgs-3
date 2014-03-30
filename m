From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharp: fix missing --replace argument
Date: Sun, 30 Mar 2014 07:30:17 +0000
Message-ID: <2074.c39019650@nixpkgs.nixlore.dev>
In-Reply-To: <2074@nixpkgs.nixlore.dev>
References: <2074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2074#issuecomment-39019650
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linquize: it can't do any regexps, but you do have sed available (through stdenv).
