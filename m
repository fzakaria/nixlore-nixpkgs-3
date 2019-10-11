From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwd: 0.20 -> 0.22
Date: Fri, 11 Oct 2019 21:30:27 +0000
Message-ID: <70993.c541230799@nixpkgs.nixlore.dev>
In-Reply-To: <70993@nixpkgs.nixlore.dev>
References: <70993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70993#issuecomment-541230799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### iwd changes
```
ver 0.22:
	Fix issue with hotplug and device capability detection.
	Add support for IPv6 network configuration handling.
	Add support for embedding certificates in profiles.

ver 0.21:
	Fix issue with cleartext ACK and tunneled EAP-Success.
	Fix issue with setting bits in extended capabilities.
	Fix issue with WPA-1 information element parsing.
	Add support for handling QoS Map IE and frames.
	Add support for STATE_DIRECTORY environment.
	Add support for CONFIGURATION_DIRECTORY environment.
```

##### ell changes
```
ver 0.24:
	Add support for extended groups in settings files.

ver 0.23:
	Add support for checking if uintset is empty.

ver 0.22:
	Fix issue with DHCP and T1 timeout handling.
	Fix issue with escape characters in peer identity string.
	Add support for setting peer certificate's subject CN mask.
```

Backporting doesn't really match the policy of security fixes and bug fixes, but it's pretty much experimental. I know with each release I notice it being less broken for people.
