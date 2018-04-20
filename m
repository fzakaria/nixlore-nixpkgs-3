From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify is broken
Date: Fri, 20 Apr 2018 23:21:21 +0000
Message-ID: <39208.c383246094@nixpkgs.nixlore.dev>
In-Reply-To: <39208@nixpkgs.nixlore.dev>
References: <39208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39208#issuecomment-383246094
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, so it works on the affected system when it's offline, but crashes as soon as it goes online.

That's actually a significant difference in configuration between my two machines. One uses network-manager (and is affected), the other one uses systemd-networkd (and isn't).
