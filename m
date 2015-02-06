From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added mdp-0.93
Date: Fri, 06 Feb 2015 02:03:06 +0000
Message-ID: <6185.c73169202@nixpkgs.nixlore.dev>
In-Reply-To: <6185@nixpkgs.nixlore.dev>
References: <6185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6185#issuecomment-73169202
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's... weird. Like this?

```
-  installPhase = "make install PREFIX=$out";
+  makeFlags = "PREFIX=$(out)";
```
