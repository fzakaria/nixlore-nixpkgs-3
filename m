From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Tue, 26 Feb 2019 13:35:19 +0000
Message-ID: <56273.c467439893@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-467439893
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked here:

```
CFLAGS	+= -I/nix/store/88hiwjz0j0379p9mpixr1xmaqwcbzlc7-live555-2018.10.17/include/liveMedia -I/nix/store/88hiwjz0j0379p9mpixr1xmaqwcbzlc7-live555-2018.10.17/include/groupsock/ -I/nix/store/88hiwjz0j0379p9mpixr1xmaqwcbzlc7-live555-2018.10.17/include/UsageEnvironment/ -I/nix/store/88hiwjz0j0379p9mpixr1xmaqwcbzlc7-live555-2018.10.17/include/BasicUsageEnvironment/
LDFLAGS	+= -L/nix/store/88hiwjz0j0379p9mpixr1xmaqwcbzlc7-live555-2018.10.17/lib ....
```
Now I am in the '/build/ga/client' directory first some easy errors give a update when I am stuck next time.
