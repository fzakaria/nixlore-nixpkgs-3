From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redis module fails to disable Transparent Huge Pages (THP) in container
Date: Mon, 21 Oct 2019 18:14:08 +0000
Message-ID: <71414.c544639740@nixpkgs.nixlore.dev>
In-Reply-To: <71414@nixpkgs.nixlore.dev>
References: <71414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71414#issuecomment-544639740
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this obviously shouldn't be inside the attrset after the `mkIf`. ;-)
