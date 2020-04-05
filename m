From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Sun, 05 Apr 2020 14:47:14 +0000
Message-ID: <83909.c609427598@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-609427598
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed 23 packages this morning. That's more like it!

3 due to a removed patches
4 due to updating adjacent metadata
8 generated files updated (generated with bareURLs)
3 files removed entirely
3 due to marking package as broken or partially broken
1 due to the URL directly changing
1 due to whitespace differences (indenting fixed)

Additionally, 5 pkgs that were either just added or previously correct had bare URLs introduced, they were also fixed.
