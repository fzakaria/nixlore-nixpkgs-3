From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepalived: 1.4.2 -> 1.4.5, patch CVE-2018-19115
Date: Tue, 12 Nov 2019 16:22:41 +0000
Message-ID: <72278.c552968564@nixpkgs.nixlore.dev>
In-Reply-To: <72278@nixpkgs.nixlore.dev>
References: <72278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72278#issuecomment-552968564
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite some time since I used keepalived on NixOS... and back then, it was only in a test environment, no production usage. PR looks good to me... however, I currently don't have anything in place to properly test the behavior besides running the binary. As @risicle suggested, a NixOS test could prove quite valuable.
