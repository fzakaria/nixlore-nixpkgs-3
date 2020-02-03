From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep.base fails with undefined symbol: xmemdup
Date: Mon, 03 Feb 2020 21:57:31 +0000
Message-ID: <76927.c581638402@nixpkgs.nixlore.dev>
In-Reply-To: <76927@nixpkgs.nixlore.dev>
References: <76927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76927#issuecomment-581638402
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, no demand to return `unar` to the channel-blocking set?

It's probably okay to leave off, although I don't think it would hurt either way.
