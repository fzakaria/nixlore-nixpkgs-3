From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox non-ESR cannot access microphone
Date: Tue, 16 May 2017 10:15:16 +0000
Message-ID: <23702.c301738254@nixpkgs.nixlore.dev>
In-Reply-To: <23702@nixpkgs.nixlore.dev>
References: <23702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23702#issuecomment-301738254
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting media.navigator.audio.full_duplex to false in about:config solves the issue for me too. Still no video though even though camera works with gnome3.cheese.
