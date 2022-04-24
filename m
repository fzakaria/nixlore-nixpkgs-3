From: "NoraCodes" <NoraCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Sun, 24 Apr 2022 15:26:54 +0000
Message-ID: <70939.c1107863414@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-1107863414
X-GitHub-Login: NoraCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I just ran into this on Fedora as well. The same fix (modifying the `nix-daemon` unit) worked for me.
