From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.25.1 -> 1.26.1
Date: Tue, 03 Jan 2017 15:13:18 +0000
Message-ID: <21614.c270135955@nixpkgs.nixlore.dev>
In-Reply-To: <21614@nixpkgs.nixlore.dev>
References: <21614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21614#issuecomment-270135955
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's not part of stdenv directly. (A copy of busybox is included in the stdenv bootstrap tools, but those must be updated manually.) So this can go to master directly.
