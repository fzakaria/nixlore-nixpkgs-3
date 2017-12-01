From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nat port forwarding ranges
Date: Fri, 01 Dec 2017 06:50:49 +0000
Message-ID: <32212.c348416085@nixpkgs.nixlore.dev>
In-Reply-To: <32212@nixpkgs.nixlore.dev>
References: <32212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32212#issuecomment-348416085
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless my memory is wrong, the firewall module uses this API: {from=a; to=b;}. Perhaps these modules should use same style?
