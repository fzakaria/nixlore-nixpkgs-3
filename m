From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluez: bluez: heap-based out-of-bounds write in avrcp browsing response generation
Date: Thu, 24 Dec 2026 00:13:16 +0000
Message-ID: <606504.c8014145386@nixpkgs.nixlore.dev>
In-Reply-To: <606504@nixpkgs.nixlore.dev>
References: <606504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606504#issuecomment-8014145386
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#591835 bumps bluez to 5.88 which contains a whole bunch of out-of-bounds access fixes, including https://github.com/bluez/bluez/commit/b21c216d580cf303681bfe9eab60a5414d8b6cc0 which sounds a lot like this issue?
