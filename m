From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elm 0.19.1
Date: Mon, 21 Oct 2019 19:33:27 +0000
Message-ID: <71538.c544671581@nixpkgs.nixlore.dev>
In-Reply-To: <71538@nixpkgs.nixlore.dev>
References: <71538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71538#issuecomment-544671581
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is GHC 8.8 stable?

it was released 2 months ago, but the reason elm-format fails is due to MonadFail proposal that has been unveiling for a few releases.
