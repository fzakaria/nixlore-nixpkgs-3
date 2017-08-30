From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/piwik: Adjust to recent NixOS changes, use nginx's virtualHost instead of replicating
Date: Wed, 30 Aug 2017 20:15:09 +0000
Message-ID: <28749.c326105906@nixpkgs.nixlore.dev>
In-Reply-To: <28749@nixpkgs.nixlore.dev>
References: <28749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28749#issuecomment-326105906
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Thanks for the hint, I updated the SSL handling to adjust for that forceSSL and addSSL are now mutually exclusive. That's all that has changed, right? Nice change btw. 👍
