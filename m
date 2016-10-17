From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peruse: init at 1.1
Date: Mon, 17 Oct 2016 12:24:03 +0000
Message-ID: <19621.c254192534@nixpkgs.nixlore.dev>
In-Reply-To: <19621@nixpkgs.nixlore.dev>
References: <19621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19621#issuecomment-254192534
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `kirigami` is a Tier 1 library, I think it should go in `qt5LibsFun` so that it gets built for every available version of Qt. That will also give us a seamless transition when it eventually moves into Frameworks.
