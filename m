From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs channel names no longer contain git commit hash
Date: Mon, 12 Sep 2016 21:17:04 +0000
Message-ID: <18544.c246496584@nixpkgs.nixlore.dev>
In-Reply-To: <18544@nixpkgs.nixlore.dev>
References: <18544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18544#issuecomment-246496584
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm mistaken, I think this is what you want:

```
git remote add channels git://github.com/NixOS/nixpkgs-channels.git
git fetch channels
```
