From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant starts before wlan interface is ready
Date: Fri, 19 Feb 2016 22:50:15 +0000
Message-ID: <13136.c186440181@nixpkgs.nixlore.dev>
In-Reply-To: <13136@nixpkgs.nixlore.dev>
References: <13136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13136#issuecomment-186440181
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What versions are you running?
I always have a group of these:

```
Feb 19 22:34:39 nixus systemd[1]: Reached target All Network Interfaces.
Feb 19 22:34:39 nixus systemd[1]: Starting Networking Setup...
Feb 19 22:34:39 nixus systemd[1]: Starting DHCP Client...
Feb 19 22:34:39 nixus wpa_supplicant[642]: Successfully initialized wpa_supplicant
```

However, I am running latest unstable (nixpkgs-16.03pre76763.be0abb3). Have never had issues in the last few months.
