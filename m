From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Thu, 14 Nov 2019 22:09:53 +0000
Message-ID: <72038.c554103585@nixpkgs.nixlore.dev>
In-Reply-To: <72038@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#issuecomment-554103585
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer @risicle - upstream has merged my changes to automatically install the headers so I've updated to the most recent commit.  Tests are still broken upstream but I've filed an issue (but note the Python tests which depend on the C library work correctly.)
