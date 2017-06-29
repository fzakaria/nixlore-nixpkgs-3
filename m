From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS Manual: Make it easier to debug
Date: Thu, 29 Jun 2017 00:06:47 +0000
Message-ID: <26940.c311825681@nixpkgs.nixlore.dev>
In-Reply-To: <26940@nixpkgs.nixlore.dev>
References: <26940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26940#issuecomment-311825681
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. why is it a partability problem? All of these derivations are using bash, no matter on which system. Apart from that, you can't even execute the generic stdenv without bash.
