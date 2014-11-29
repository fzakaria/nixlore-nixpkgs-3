From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE and PulseAudio Not Working
Date: Sat, 29 Nov 2014 22:56:55 +0000
Message-ID: <5180.c64968413@nixpkgs.nixlore.dev>
In-Reply-To: <5180@nixpkgs.nixlore.dev>
References: <5180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5180#issuecomment-64968413
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on a system using nixpkgs revision c347f1c but on an older system which I haven't updated in a while the KDE sound settings test does work, this uses 7bd3921 and `gst-inspect pulsesink` returns a lot of output.
