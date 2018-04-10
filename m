From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow setting cargoSha256 to null.
Date: Tue, 10 Apr 2018 19:26:48 +0000
Message-ID: <38573.c380219002@nixpkgs.nixlore.dev>
In-Reply-To: <38573@nixpkgs.nixlore.dev>
References: <38573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38573#issuecomment-380219002
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I like this, sha256 = null was removed from fetchurl for a reason.
