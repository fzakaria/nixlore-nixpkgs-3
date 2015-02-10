From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The MySql 5.5.40 download URL is broken for me
Date: Tue, 10 Feb 2015 11:51:15 +0000
Message-ID: <6219.c73687343@nixpkgs.nixlore.dev>
In-Reply-To: <6219@nixpkgs.nixlore.dev>
References: <6219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6219#issuecomment-73687343
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in mirrors and URLs don't cause any rebuilds. That's the main point why fetchurl is a fixed-output derivation.
