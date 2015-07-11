From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor.nixos.org broken patch for rtv 1.4 -> 1.4.1 and CVE-2014-5979
Date: Sat, 11 Jul 2015 20:21:31 +0000
Message-ID: <8751.c120658532@nixpkgs.nixlore.dev>
In-Reply-To: <8751@nixpkgs.nixlore.dev>
References: <8751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8751#issuecomment-120658532
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm…

```
The TV Bengali Open Directory (aka com.TVBengali) application 1.4 for Android does not verify X.509 certificates from SSL servers, which allows man-in-the-middle attackers to spoof servers and obtain sensitive information via a crafted certificate.    
```

That does not sound like this CVE is for rtv.
