From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluentd: 1.2.3 -> 1.4.2
Date: Wed, 10 Apr 2019 10:18:54 +0000
Message-ID: <59234.c481631840@nixpkgs.nixlore.dev>
In-Reply-To: <59234@nixpkgs.nixlore.dev>
References: <59234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59234#issuecomment-481631840
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais thanks for pointing me to `gem-config`. I added an override for `thrift` and I can confirm `fluentd` now builds on both `x86_64-linux` and `x86_64-darwin`. I'll merge if ofborg agrees.
