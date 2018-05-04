From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix ext4 and crc32c-intel interactions
Date: Fri, 04 May 2018 09:25:52 +0000
Message-ID: <39953.c386548579@nixpkgs.nixlore.dev>
In-Reply-To: <39953@nixpkgs.nixlore.dev>
References: <39953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39953#issuecomment-386548579
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it cleaner to just remove crc32c_generic from the list of modules? (I.e. revert 8787c131ed21e9132cd2deba7c63d865feecf415.)
