From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Sun, 20 Jan 2019 18:25:30 +0000
Message-ID: <50596.c455890078@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#issuecomment-455890078
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure if it is this PR that changed it, but it looks like `adb` and other useful tools end up in `libexec` instead of `bin` in `platform-tools`, so they are no longer available on PATH.

Is this a bug, or is there some other recommended way of installing `adb`?
