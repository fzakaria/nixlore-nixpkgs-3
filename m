From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: fix on darwin
Date: Wed, 09 Aug 2017 19:44:25 +0000
Message-ID: <28056.c321361222@nixpkgs.nixlore.dev>
In-Reply-To: <28056@nixpkgs.nixlore.dev>
References: <28056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28056#issuecomment-321361222
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary doesn't work for me.

```
/nix/store/1hg5k2yfwicf9n1iqwsxj7g628fm64r5-miniupnpc-1.9.20160209/bin/upnpc
dyld: Library not loaded: /usr/lib/libminiupnpc.16.dylib
  Referenced from: /nix/store/1hg5k2yfwicf9n1iqwsxj7g628fm64r5-miniupnpc-1.9.20160209/bin/upnpc
  Reason: image not found
Trace/BPT trap: 5
```
