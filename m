From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundsource: 6.2.0 -> 6.3.1
Date: Wed, 16 Dec 2026 15:06:34 +0000
Message-ID: <602973.r6373950899@nixpkgs.nixlore.dev>
In-Reply-To: <602973@nixpkgs.nixlore.dev>
References: <602973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602973#pullrequestreview-6373950899
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built on `aarch64-darwin`
I ran the app successfully ✅

```bash
❯ APP=results/soundsource-aarch64-darwin/Applications/SoundSource.app

❯ defaults read "$PWD/$APP/Contents/Info.plist" CFBundleShortVersionString
6.3.1
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
