From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling TCP stream to PulseAudio does not configure the firewall
Date: Sun, 11 Feb 2018 17:29:02 +0000
Message-ID: <34852.c364769677@nixpkgs.nixlore.dev>
In-Reply-To: <34852@nixpkgs.nixlore.dev>
References: <34852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34852#issuecomment-364769677
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, services do not open the firewall, with a few exceptions (notably sshd) and rely instead of the user making an active decision to put a hole in it. I think this is working as intended.
