From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling TCP stream to PulseAudio does not configure the firewall
Date: Sun, 11 Feb 2018 19:06:38 +0000
Message-ID: <34852.c364778177@nixpkgs.nixlore.dev>
In-Reply-To: <34852@nixpkgs.nixlore.dev>
References: <34852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34852#issuecomment-364778177
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sshd` case is special because accidentally blocking SSH can be very hard to fix.
