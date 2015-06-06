From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxGuest: replace requires/after with bindsTo
Date: Sat, 06 Jun 2015 14:47:00 +0000
Message-ID: <8113.c109590208@nixpkgs.nixlore.dev>
In-Reply-To: <8113@nixpkgs.nixlore.dev>
References: <8113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8113#issuecomment-109590208
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could add this to the existing virtualbox test. Right now it's testing minimal initrd-only guests, so I think it would be nice if we'd build real guest images there.
