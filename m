From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrappers: build with -static-pie
Date: Sat, 26 Dec 2026 18:24:28 +0000
Message-ID: <597236.c8100136097@nixpkgs.nixlore.dev>
In-Reply-To: <597236@nixpkgs.nixlore.dev>
References: <597236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597236#issuecomment-8100136097
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken security wrappers on armv7l systems, see:

- https://github.com/NixOS/nixpkgs/issues/606625

Fix is in:

- https://github.com/NixOS/nixpkgs/pull/607723
