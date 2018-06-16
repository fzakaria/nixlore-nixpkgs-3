From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementine: misses gstreamer plugins to play flac.
Date: Sat, 16 Jun 2018 01:05:15 +0000
Message-ID: <39960.c397775434@nixpkgs.nixlore.dev>
In-Reply-To: <39960@nixpkgs.nixlore.dev>
References: <39960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39960#issuecomment-397775434
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay, I found my older issue #39179; the fix there was #38513, which I recall verifying locally.  So somewhere in that neighborhood could be a good starting point for a bisect.
