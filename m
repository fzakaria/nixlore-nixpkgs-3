From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Sun, 04 Jan 2015 18:22:13 +0000
Message-ID: <5492.c68642814@nixpkgs.nixlore.dev>
In-Reply-To: <5492@nixpkgs.nixlore.dev>
References: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492#issuecomment-68642814
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, maybe this is a regression since we merged sbin into bin? ab04b7d0bba24d068ee57c25050ecf73a428c552
