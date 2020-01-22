From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 79.0.3945.88 -> 79.0.3945.117
Date: Wed, 22 Jan 2020 04:21:29 +0000
Message-ID: <77299.c577000810@nixpkgs.nixlore.dev>
In-Reply-To: <77299@nixpkgs.nixlore.dev>
References: <77299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77299#issuecomment-577000810
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the six things I was thinking of were 
```
chromium
chromiumBeta
chromiumDev
google-chrome
google-chrome-beta
google-chrome-dev
```

but I guess we have 9 things with the inclusion of the aarch64 chromium builds.

Please take over this PR (i.e. make a new one) if changes are needed, I removed myself from maintainers.

One thing I have sometimes done is hold back a `chromiumDev` upgrade by removing the version bump for just that channel in `upstream-info.nix`, but I do not know if that is appropriate here.
