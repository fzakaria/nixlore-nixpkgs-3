From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] systemd: Add ability to define networks
Date: Wed, 26 Nov 2014 19:29:18 +0000
Message-ID: <5043.c64698554@nixpkgs.nixlore.dev>
In-Reply-To: <5043@nixpkgs.nixlore.dev>
References: <5043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5043#issuecomment-64698554
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo I was hoping for more reliability and ease of use in the networking scripts. However, the more I dig into this it seems like it doesn't quite fit the bill for our intended use case. On the bright side, I've refactored the old scripts so that they are in a much better state.
