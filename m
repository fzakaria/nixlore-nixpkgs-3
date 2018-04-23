From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Mon, 23 Apr 2018 18:36:45 +0000
Message-ID: <37173.c383678335@nixpkgs.nixlore.dev>
In-Reply-To: <37173@nixpkgs.nixlore.dev>
References: <37173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37173#issuecomment-383678335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the problem most likely isn't in dhcpcd _itself_ but in the test.  However, nobody knows how to fix the test (so far), so this PR as-is would block channel (I assume nothing's changed since then).
