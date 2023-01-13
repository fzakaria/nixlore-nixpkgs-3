From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Fri, 13 Jan 2023 11:44:00 +0000
Message-ID: <63869.c1381743033@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-1381743033
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this can result in a lockout would it be better to default `dynamicEndpointRefreshRestartSeconds` to some non-zero value, so that peers will retry on some timescale by default?
