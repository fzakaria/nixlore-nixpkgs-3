From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Wed, 06 Jul 2016 00:20:33 +0000
Message-ID: <16090.c230640156@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-230640156
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well thanks for the outputs, but they are not really helpful to me because they don't show the error :disappointed:
From the [default config](https://w1.fi/cgit/hostap/plain/hostapd/hostapd.conf):

```
# For nl80211, this parameter can be used to request the AP interface to be
# added to the bridge automatically (brctl may refuse to do this before hostapd
# has been started to change the interface mode). If needed, the bridge
# interface is also created.
#bridge=br0
```

Maybe this is enough to get everything working.
