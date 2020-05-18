From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: default rule should be first
Date: Mon, 18 May 2020 01:58:21 +0000
Message-ID: <87579.c629905068@nixpkgs.nixlore.dev>
In-Reply-To: <87579@nixpkgs.nixlore.dev>
References: <87579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87579#issuecomment-629905068
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could something be added to the test for this, say by setting `extraRules` to something that overrides the default and checking that `sudo(1)` behaves accordingly?
