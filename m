From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP arduino core upgrade.
Date: Sun, 10 May 2020 18:54:52 +0000
Message-ID: <87479.r408770863@nixpkgs.nixlore.dev>
In-Reply-To: <87479@nixpkgs.nixlore.dev>
References: <87479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87479#pullrequestreview-408770863
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You missed some of the updates, that's why the build is failing:

`appbundler-1.0ea-arduino5` and maybe others, please go through `build/build.xml` and double-check if there is something else to fix.
