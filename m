From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reverts kernel bump + patch
Date: Thu, 07 Feb 2019 11:11:28 +0000
Message-ID: <55092.c461377975@nixpkgs.nixlore.dev>
In-Reply-To: <55092@nixpkgs.nixlore.dev>
References: <55092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55092#issuecomment-461377975
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving back to 4.14 seems to break zram support because https://github.com/NixOS/nixpkgs/pull/52991 changed the default to `zstd`. Which is missing in 4.14.
