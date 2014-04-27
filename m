From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Changed meta.platforms to meta.hydraPlatforms
Date: Sun, 27 Apr 2014 20:47:22 +0000
Message-ID: <2422.c41508511@nixpkgs.nixlore.dev>
In-Reply-To: <2422@nixpkgs.nixlore.dev>
References: <2422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2422#issuecomment-41508511
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw 06f5980 and remembered [this](http://comments.gmane.org/gmane.linux.distributions.nixos/11910) post on the mailing list in which is stated in the paragraph to `meta.platforms`

```
However, the majority of packages should specify no "platforms" at all!
```

I interpreted this as "one shouldn't use meta.platforms but meta.hydraPlatforms instead". But your comments on 06f5980 make things clear for me. Therefor I close this pull request as it does not make any sense to me now.
