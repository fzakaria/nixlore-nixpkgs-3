From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pulseaudio: Update from 4.0 to 5.0"
Date: Sun, 27 Apr 2014 13:13:09 +0000
Message-ID: <2421.c41496191@nixpkgs.nixlore.dev>
In-Reply-To: <2421@nixpkgs.nixlore.dev>
References: <2421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2421#issuecomment-41496191
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github does not allow attaching files, but I've posted a mail to the list showing a minute's worth of logs. The interesting part is that it almost constantly tries to create and destroy ALSA sinks.
