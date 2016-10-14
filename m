From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name?>.ip4 address lost after suspend
Date: Fri, 14 Oct 2016 07:52:41 +0000
Message-ID: <19521.c253733290@nixpkgs.nixlore.dev>
In-Reply-To: <19521@nixpkgs.nixlore.dev>
References: <19521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19521#issuecomment-253733290
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, with `networkign.useNetworkd = true;` I don't get an address at all.
