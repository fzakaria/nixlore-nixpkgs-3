From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gn: 20190403 -> 2020-03-09
Date: Mon, 06 Apr 2020 16:18:05 +0000
Message-ID: <83290.c609893430@nixpkgs.nixlore.dev>
In-Reply-To: <83290@nixpkgs.nixlore.dev>
References: <83290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83290#issuecomment-609893430
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/backports I just realized that I'll need this change on `20.03` as well to update Chromium (version 83 should be released on May 19). Should I backport this PR or write a specific patch for `20.03` to override `gn` for `chromium`?
