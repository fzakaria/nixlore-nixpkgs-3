From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` command not updating (possible libutempter problem)
Date: Tue, 18 Feb 2020 20:57:47 +0000
Message-ID: <80302.c587836233@nixpkgs.nixlore.dev>
In-Reply-To: <80302@nixpkgs.nixlore.dev>
References: <80302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80302#issuecomment-587836233
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've discovered that this was an "issue" in xmonad (or rather, this is a feature that other window managers add that xmonad does not)

See https://github.com/xmonad/xmonad/issues/212 for more details
