From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Tue, 19 May 2020 08:33:35 +0000
Message-ID: <75435.c630671932@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-630671932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now fighting with a `python` program not loaded correctly from meson:

```
tests/meson.build:50:0: ERROR: Program(s) ['unittest_inspector.py'] not found or not executable
```

I'm not sure how to fix this one. (I'm not familiar enough with meson).
