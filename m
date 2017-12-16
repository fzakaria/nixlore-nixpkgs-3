From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: allow user to disable tooltips
Date: Sat, 16 Dec 2017 21:00:56 +0000
Message-ID: <32741.c352211522@nixpkgs.nixlore.dev>
In-Reply-To: <32741@nixpkgs.nixlore.dev>
References: <32741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32741#issuecomment-352211522
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromium.googlesource.com/chromium/src.git/+/62.0.3178.1/base/allocator/partition_allocator/partition_alloc.cc#934

Electron was recently updated (https://github.com/NixOS/nixpkgs/commit/680f3ad4652e9d49944bcd8f70c21e2beca38f70), that's probably what's causing the issue.
