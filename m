From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Sun, 14 Apr 2019 11:43:56 +0000
Message-ID: <58960.c482955632@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#issuecomment-482955632
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thanks for the advice! After testing, though, what worked was setting `automake` and `autoconf` as nativeBuildInputs, and overriding `automakeFlags` to `--add-missing`.
