From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd: patch CVE-2026-151535
Date: Fri, 18 Dec 2026 19:06:17 +0000
Message-ID: <604124.c7850574697@nixpkgs.nixlore.dev>
In-Reply-To: <604124@nixpkgs.nixlore.dev>
References: <604124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604124#issuecomment-7850574697
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

26.05 does have wpa_supplicant 2.12, so if that is affected it should probably be patched. Meanwhile hostapd in 26.05 is indeed older.
