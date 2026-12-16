From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniwm: 0.9.0 -> 0.9.5
Date: Wed, 16 Dec 2026 15:00:44 +0000
Message-ID: <602525.r6373830948@nixpkgs.nixlore.dev>
In-Reply-To: <602525@nixpkgs.nixlore.dev>
References: <602525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602525#pullrequestreview-6373830948
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built on `aarch64-darwin`

I ran:
```
❯ APP=results/omniwm-aarch64-darwin/Applications/OmniWM.app

❯ defaults read "$PWD/$APP/Contents/Info.plist" CFBundleShortVersionString
0.9.5
```
I ran the app and it tiles correctly.

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
