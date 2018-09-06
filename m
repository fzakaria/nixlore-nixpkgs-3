From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] some `recurseIntoAttrs` hackery
Date: Thu, 06 Sep 2018 19:14:11 +0000
Message-ID: <45841.c419209603@nixpkgs.nixlore.dev>
In-Reply-To: <45841@nixpkgs.nixlore.dev>
References: <45841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45841#issuecomment-419209603
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @edolstra regardless of the `recurseIntoAttrs` hackery, what about the new metric? Would you merge that if I split in into a separate PR?

The problem with https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-414062763 is that hydra metrics graphs like memory consumption and etc don't make too much sense without knowing the number of packages it tried to evaluate.
