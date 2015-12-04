From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.pvr-hts: init at 2.1.18
Date: Fri, 04 Dec 2015 17:09:30 +0000
Message-ID: <11369.c162023847@nixpkgs.nixlore.dev>
In-Reply-To: <11369@nixpkgs.nixlore.dev>
References: <11369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11369#issuecomment-162023847
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I wanted to wait on the channel update to test before committing and now kodi segfaults (from unstable channel, no plugins enabled):

```
[page@leaf:~]$ kodi
/nix/store/a1svf04r51khz5sx99y81ixw5cyw244d-kodi-15.2/bin/.kodi-wrapped: line 165:  7440 Segmentation fault      "$LIBDIR/${bin_name}/${bin_name}.bin" $SAVED_ARGS
```
