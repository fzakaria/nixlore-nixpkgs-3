From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver inside a systemd container (Cannot open virtual console 7 (No such file or directory))
Date: Thu, 08 Jun 2017 13:51:32 +0000
Message-ID: <23043.c307109695@nixpkgs.nixlore.dev>
In-Reply-To: <23043@nixpkgs.nixlore.dev>
References: <23043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23043#issuecomment-307109695
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is resolved in 17.03 by using `allowDevices`.
