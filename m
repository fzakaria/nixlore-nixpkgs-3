From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandas: Update to 0.16.1
Date: Tue, 23 Jun 2015 10:43:57 +0000
Message-ID: <8288.c114441443@nixpkgs.nixlore.dev>
In-Reply-To: <8288@nixpkgs.nixlore.dev>
References: <8288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8288#issuecomment-114441443
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=== The build failed due to running out of memory:
```

sigh.

I disabled some tests which is a terrible way of dealing with the failures but I spent quite a while investigating and I have no idea what's going on (one failing test seems to be windows specific??) but this now builds OK locally for all versions.
