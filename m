From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxWrapper: Fail if deprecated enableVLC option exists
Date: Sun, 12 Aug 2018 17:17:37 +0000
Message-ID: <44934.c412357699@nixpkgs.nixlore.dev>
In-Reply-To: <44934@nixpkgs.nixlore.dev>
References: <44934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44934#issuecomment-412357699
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole `plugins = ...` can be cleaned except for flash, removing some packages completely, too.  I have a WIP on that, planning to submit it a few days later, after this PR (it will conflict anyway).
