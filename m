From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash 4.2 patches 25 through 39
Date: Wed, 21 Nov 2012 11:42:07 +0000
Message-ID: <192.c10593924@nixpkgs.nixlore.dev>
In-Reply-To: <192@nixpkgs.nixlore.dev>
References: <192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192#issuecomment-10593924
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot update bash in the `master` branch without re-building almost every single package in NIxpkgs. To reduce the load, these kind of updates are accumulated in the `tdenv-updates` branch, which already has those patches.
