From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: light is not working withough root
Date: Thu, 18 Oct 2018 17:41:35 +0000
Message-ID: <48623.c431098985@nixpkgs.nixlore.dev>
In-Reply-To: <48623@nixpkgs.nixlore.dev>
References: <48623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48623#issuecomment-431098985
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm do you have #47544 in the commit you're using? It does those things for you, and should have different text in nixos-option.  Try updating I suppose, and please report if any of that is needed beyond enabling and adding yourself to the group.
