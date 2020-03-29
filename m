From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Python packages set updates
Date: Sun, 29 Mar 2020 15:12:23 +0000
Message-ID: <83676.c605651810@nixpkgs.nixlore.dev>
In-Reply-To: <83676@nixpkgs.nixlore.dev>
References: <83676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83676#issuecomment-605651810
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't work due to https://github.com/pytest-dev/pytest-asyncio/issues/141 :(. There is a patch for this issue on https://github.com/pytest-dev/pytest-asyncio/pull/142, but it's incompatible with older versions.
