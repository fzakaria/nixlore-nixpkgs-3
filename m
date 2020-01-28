From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: Switch to Python 3
Date: Tue, 28 Jan 2020 23:07:28 +0000
Message-ID: <75877.c579514431@nixpkgs.nixlore.dev>
In-Reply-To: <75877@nixpkgs.nixlore.dev>
References: <75877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75877#issuecomment-579514431
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nsis seems to still be using Python 2: https://github.com/kichik/nsis/blob/master/INSTALL#L8

If this is a blocker, I suggest removing the NSIS expression from all-packages.
