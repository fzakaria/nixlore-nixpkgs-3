From: "nulluminare" <nulluminare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs on shutdown
Date: Wed, 25 Jul 2018 23:37:02 +0000
Message-ID: <44021.c407929611@nixpkgs.nixlore.dev>
In-Reply-To: <44021@nixpkgs.nixlore.dev>
References: <44021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44021#issuecomment-407929611
X-GitHub-Login: nulluminare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok  thank you, I didn't know about that. Also `systemctl hibernate` worked fine.
Turns out in my case problem was caused by BIOS/UEFI on my machine. It cannot handle GPT layout with some distributions properly.
