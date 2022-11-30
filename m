From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live media on Dell XPS 15 9570. 18.09 and 19.09pre won't boot. 17.09 boots but cannot start display manager.
Date: Wed, 30 Nov 2022 20:04:04 +0000
Message-ID: <56514.c1332676710@nixpkgs.nixlore.dev>
In-Reply-To: <56514@nixpkgs.nixlore.dev>
References: <56514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56514#issuecomment-1332676710
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a NixOS issue. If the kernel/mesa don't support your hardware properly, there's little we can do about that. We also can't ship a proprietary driver.
