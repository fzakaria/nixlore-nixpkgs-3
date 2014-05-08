From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 12:08:43 +0000
Message-ID: <2570.c42542265@nixpkgs.nixlore.dev>
In-Reply-To: <2570@nixpkgs.nixlore.dev>
References: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570#issuecomment-42542265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-detection: having changing output isn't very useful, so here I'm following the principle of least surprise (in fetchurl output you'll hardly miss the additional info stripped from patches).

It isn't really github's error. The change I saw is from the optional header after `@@...@@`, which was presumable because of git update. For cgit it's also adding the cgit version at the end of the patch (really silly).
