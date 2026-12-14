From: "maeng22" <maeng22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianoteq: copy LV2 binaries to /lib/lv2
Date: Mon, 14 Dec 2026 19:43:11 +0000
Message-ID: <601952.c7711650825@nixpkgs.nixlore.dev>
In-Reply-To: <601952@nixpkgs.nixlore.dev>
References: <601952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601952#issuecomment-7711650825
X-GitHub-Login: maeng22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works as well. Maybe the same change can be made to support VST3 as well, but this is not a trivial job because VST3 support has only started from Pianoteq 9 and prior versions doesn't have VST3 binaries. I'll leave that for another contributors.
