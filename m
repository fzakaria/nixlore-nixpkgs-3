From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time.timeZone: default to GMT
Date: Tue, 19 Dec 2017 23:26:26 +0000
Message-ID: <32868.c352917759@nixpkgs.nixlore.dev>
In-Reply-To: <32868@nixpkgs.nixlore.dev>
References: <32868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32868#issuecomment-352917759
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this does change the default behaviour where the value `null` means the timezone defaults to UTC and can be set imperatively using `timedatectl`. This was introduced in: https://github.com/NixOS/nixpkgs/commit/a0d464033c2bacffa9c05d27903fb03cd09ace46 by @lheckemann.
