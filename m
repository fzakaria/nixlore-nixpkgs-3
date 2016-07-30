From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapiIntel driver broken with unstable
Date: Sat, 30 Jul 2016 11:17:49 +0000
Message-ID: <17264.c236359771@nixpkgs.nixlore.dev>
In-Reply-To: <17264@nixpkgs.nixlore.dev>
References: <17264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17264#issuecomment-236359771
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should now be fixed in the staging branch, .  (At least I get hardware acceleration on my laptop using `mpv --hwdec=vaapi ...`.)
