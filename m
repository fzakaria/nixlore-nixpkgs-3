From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: init at 0.2.0
Date: Sun, 08 Sep 2019 04:43:42 +0000
Message-ID: <68279.c529169266@nixpkgs.nixlore.dev>
In-Reply-To: <68279@nixpkgs.nixlore.dev>
References: <68279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68279#issuecomment-529169266
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try installing sccache and run `sccache --start-server`, as it is now in tree.
Haven't used it on NixOS in a while, though, and I'm not sure how much it would impact this package's compilation time.
