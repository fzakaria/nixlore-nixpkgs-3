From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Fri, 13 Jan 2023 11:43:17 +0000
Message-ID: <63869.c1381742348@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-1381742348
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. I am on unstable. But what I didn't realise is that's necessary to add some additional configuration (dynamicEndpointRefreshRestartSeconds or dynamicEndpointRefreshSeconds) in order for it to retry.
