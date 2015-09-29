From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Fix build on Darwin
Date: Tue, 29 Sep 2015 12:50:49 +0000
Message-ID: <10126.c144048600@nixpkgs.nixlore.dev>
In-Reply-To: <10126@nixpkgs.nixlore.dev>
References: <10126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10126#issuecomment-144048600
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre I think we need to rename the current no-xcode.patch then add yours. The current no-xcode.patch still works with v0_10 and I am assuming v0_12 which is on [staging](/nixos/nixpkgs/tree/staging).
