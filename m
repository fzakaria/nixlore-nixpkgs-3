From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Tue, 30 Oct 2018 12:13:09 +0000
Message-ID: <47594.c434276674@nixpkgs.nixlore.dev>
In-Reply-To: <47594@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#issuecomment-434276674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok there is a setting to specify this manually. However dlopen fails here for some reason:

```
Sourcetrail was unable to locate Java on this machine.
Please make sure to provide the correct Java Path in the preferences.

Error: Could not load library "/nix/store/5lcwd2h26m64f8hln9b3m29jprl06n5y-openjdk-8u181b13/lib/openjdk/jre/lib/amd64/server/libjvm.so"
```
