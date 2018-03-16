From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Fri, 16 Mar 2018 08:57:41 +0000
Message-ID: <36842.c373646200@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373646200
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `meta.description`. The current plan is: as this is a pure addition, and the external interface is very limited and similar to the NixOS tests, I will merge it after a day or so (unless there are explicit objections here — I reserve the right but make no promise to copy them here from elsewhere, of course). Then I submit Nixpkgs test support to ofBorg. Once tests are useful, I hope to get more of them; once there are more tests, better abstractions can be put behind the same interface.
