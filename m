From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 47.0.2526.106 - > 48.0.2564.97 (security fixes)
Date: Sun, 31 Jan 2016 11:16:49 +0000
Message-ID: <12692.c177470205@nixpkgs.nixlore.dev>
In-Reply-To: <12692@nixpkgs.nixlore.dev>
References: <12692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12692#issuecomment-177470205
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah.
Stable = current production ready and supported.
Beta = testing pre-release of stable (commonly a version major bump. Only new features considered ready are merged from git master.)
Dev = very, very bleeding edge and changes almost constantly due to churn. Utterly unstable. Suitable only if you want to play with chromium's source code and assist with chromium development.

I'll propose another merge with the fix and in the long term I will see what I can do about creating a chromiumDev which is more suitable for a chromium developer to use. If any were to be so inclined to choose to do so.
