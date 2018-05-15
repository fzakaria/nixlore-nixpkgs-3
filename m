From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg does not have fallback non-graphical pinentry on macOS
Date: Tue, 15 May 2018 17:35:28 +0000
Message-ID: <40528.c389250635@nixpkgs.nixlore.dev>
In-Reply-To: <40528@nixpkgs.nixlore.dev>
References: <40528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40528#issuecomment-389250635
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in pinentry-mac, but something that I would like to fix. See this comment from pinentry-mac:

https://github.com/GPGTools/pinentry-mac/blob/master/Source/main.m#L52-L82
