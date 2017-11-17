From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: how to make a patch file with git
Date: Fri, 17 Nov 2017 23:53:58 +0000
Message-ID: <31778.c345396967@nixpkgs.nixlore.dev>
In-Reply-To: <31778@nixpkgs.nixlore.dev>
References: <31778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31778#issuecomment-345396967
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only effect of filterdiff on `git diff` output seems to be the stripping of the first two lines:
```
diff --git a/a b/a
index e69de29..6178079 100644
```
Personally I've never bothered to remove them, and I'd prefer to keep the instructions simple.
