From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Tue, 07 Jul 2020 12:32:45 +0000
Message-ID: <84105.c654824119@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-654824119
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devhell with just the `boot.kernelParams` being set, did you check with `systemctl status` if there was any getty spawned on the serial console?
