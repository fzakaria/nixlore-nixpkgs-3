From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Mon, 20 Mar 2017 09:21:24 +0000
Message-ID: <23812.c287708568@nixpkgs.nixlore.dev>
In-Reply-To: <23812@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#issuecomment-287708568
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej: I fixed 2. - 5. and let `libsForQt57`, since qt58 is not darwin-compatible yet. I have to check and apply the patch 4904df80 to qt-5/5.8, which will have to be a separate PR.
