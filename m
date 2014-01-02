From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Place stumpish from stumpwm's contrib in bin/
Date: Thu, 02 Jan 2014 19:02:47 +0000
Message-ID: <1451.c31475449@nixpkgs.nixlore.dev>
In-Reply-To: <1451@nixpkgs.nixlore.dev>
References: <1451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1451#issuecomment-31475449
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, xprop is a separate package which could be missing… I guess there is a choice whether to inject a line adding path to xprop with sed or use wrapProgram.
