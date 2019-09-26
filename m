From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cura update
Date: Thu, 26 Sep 2019 11:41:15 +0000
Message-ID: <69435.c535465040@nixpkgs.nixlore.dev>
In-Reply-To: <69435@nixpkgs.nixlore.dev>
References: <69435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69435#issuecomment-535465040
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I fixed the `libarcus` build failure.
This should work now.

For future reference:
The `sed` command I modified probably has to be adjusted for one of the next updates of `libarcus`:
https://github.com/Ultimaker/libArcus/commit/c3b00288a426194b6cee1c09d0dce30dfbcf7d1f introduces a change, but this has not landed in the version tagged `4.3.0`.
