From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: cross-build
Date: Tue, 08 Jan 2019 20:57:06 +0000
Message-ID: <51831.c452448518@nixpkgs.nixlore.dev>
In-Reply-To: <51831@nixpkgs.nixlore.dev>
References: <51831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51831#issuecomment-452448518
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NixOS/nixpkgs/pull/53667. I have no idea why it is necessary to explicitly propagate these libraries though. Doesn't that usually work automatically?
