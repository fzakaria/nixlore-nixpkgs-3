From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ath10k WLAN broken on 18.09 between Dec 17 and Dec 21
Date: Tue, 17 Sep 2019 22:29:43 +0000
Message-ID: <52644.c532427167@nixpkgs.nixlore.dev>
In-Reply-To: <52644@nixpkgs.nixlore.dev>
References: <52644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52644#issuecomment-532427167
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems a recent `linuxFirmwareNonfree` should fix that issue according to the Debian bug. Since we have at least that version on 19.03 and we're not maintaining 18.09 anymore I think we can close this.
