From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 23 Nov 2026 21:22:36 +0000
Message-ID: <592161.c7114377131@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7114377131
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123212236.k5ZAfa_d2mDiS6Pt2h5VVKSf09iBJXe3Wqi_LNaptE8@z>

I'd like to see some justification for moving away from an upstream release:

```patch
   pname = "seshat-node";
-  version = "4.0.1";
+  version = "0-unstable-2026-11-19";
```

Has upstream been contacted / do they know users want a new release?
