From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Mon, 21 Jul 2014 09:31:47 +0000
Message-ID: <2688.c49586606@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-49586606
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the consensus is that all the data is signed anyway, so https doesn't add anything in terms of security. But the https url is recommended just in case something changes in the future.
