From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.0.6 -> 1.1.0
Date: Sun, 31 Jan 2016 19:32:46 +0000
Message-ID: <12624.c177594306@nixpkgs.nixlore.dev>
In-Reply-To: <12624@nixpkgs.nixlore.dev>
References: <12624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12624#issuecomment-177594306
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon files won't be installed that's why they are missing. I haven't yet noticed that there are any. `make install` won't copy them. We could still copy them manually—where does `qtpass` expect the icons to be?
