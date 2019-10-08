From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbsd: 0.9.1 -> 0.10.0
Date: Tue, 08 Oct 2019 07:04:51 +0000
Message-ID: <66948.r298565596@nixpkgs.nixlore.dev>
In-Reply-To: <66948@nixpkgs.nixlore.dev>
References: <66948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66948#pullrequestreview-298565596
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can build most direct reverse-deps on nixos :

Result of `nix-review pr 66948` [1](https://github.com/Mic92/nix-review)

  13 package were build:
- acme-client (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - bluez-alsa (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - csmith (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - fwts (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - hfsprogs (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - hopper (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - kcgi (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - libbsd (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - opendkim (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - signify (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - stress-ng (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - stubby (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)
  - swift (smbclient ,system_config_printer ,wineFull ,wine-staging ,xbmc ,xbmcPlain)

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
