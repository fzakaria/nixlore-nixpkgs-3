From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux: ath9k device loses connectivity
Date: Tue, 17 Jun 2014 13:39:57 +0000
Message-ID: <2993.c46307585@nixpkgs.nixlore.dev>
In-Reply-To: <2993@nixpkgs.nixlore.dev>
References: <2993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2993#issuecomment-46307585
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: `ip *` commands are level3. (wireless)ethernet is level2.
To debug this, you should use `iw *` commands or things like `wpa_cli status`

Last time I checked, NetworkManager was just a frontend for wpa_supplicant and did not provide a lot of logging/feedback by itself.
