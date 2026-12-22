From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 22 Dec 2026 06:50:03 +0000
Message-ID: <443520.c7940295729@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-7940295729
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is ongoing effort to create an upstream driver now: https://lore.kernel.org/linux-wireless/cover.1797474519.git.yanli.yang@bedmex.com/

Our team tested adding USB support to it last night using LLM on Q6A, and it largely worked with relatively simple changes, suggesting the current series has good foundation.
