From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Fri, 06 Nov 2020 11:44:42 +0000
Message-ID: <83321.c723037576@nixpkgs.nixlore.dev>
In-Reply-To: <83321@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#issuecomment-723037576
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies for not following up with this. I understand the need for this feature, but I am not happy with the eventual approach. 
I am of the opinion the specific hooks should propagate a generic hook that does the final wrapping, and to get there that takes more effort. I started this off in https://github.com/NixOS/nixpkgs/pull/102949. Once that is in, it would be trivial to add this feature.

Declarative wrappers is just so much more work, that is definitely not something to wait for.
