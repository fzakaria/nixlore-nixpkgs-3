From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Thu, 10 Dec 2015 01:35:46 +0000
Message-ID: <11506.c163458511@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506#issuecomment-163458511
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Let's Encrypt is also just a [ACME](https://en.wikipedia.org/wiki/Automated_Certificate_Management_Environment) provider, so we should probably just call it `acme`. Would avoid confusion down the road when (if) other CAs support the protocol.
