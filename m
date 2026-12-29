From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: set startupWMClass and startupNotify in desktop item
Date: Tue, 29 Dec 2026 09:28:32 +0000
Message-ID: <608824.r6542769308@nixpkgs.nixlore.dev>
In-Reply-To: <608824@nixpkgs.nixlore.dev>
References: <608824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608824#pullrequestreview-6542769308
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is an improvement, but I think it would be better to simply ditch `makeDesktopItem` and to use `assets/linux/com.example.piliplus.desktop` from src.

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
