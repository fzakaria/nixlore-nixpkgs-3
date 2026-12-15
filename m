From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.19.0 -> 1.19.1
Date: Tue, 15 Dec 2026 14:30:03 +0000
Message-ID: <602422.r6353097394@nixpkgs.nixlore.dev>
In-Reply-To: <602422@nixpkgs.nixlore.dev>
References: <602422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602422#pullrequestreview-6353097394
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built on `aarch64-darwin`.
I ran:
```bash
> APP=results/localsend-aarch64-darwin/Applications/LocalSend.app
> defaults read "$PWD/$APP/Contents/Info.plist" CFBundleShortVersionString
1.19.1

> open "$APP" # it opened the app
```

I transfered a file successfully. ✅

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
