From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerdp: 20160909 -> 20170201 and rename freerdpStable to freerdp_legacy
Date: Sun, 05 Feb 2017 00:17:53 +0000
Message-ID: <22432.c277487923@nixpkgs.nixlore.dev>
In-Reply-To: <22432@nixpkgs.nixlore.dev>
References: <22432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22432#issuecomment-277487923
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example,
```
libweston/compositor-rdp.c: In function 'rdp_peer_context_new':
libweston/compositor-rdp.c:621:53: error: 'RDP_PIXEL_FORMAT_B8G8R8A8' undeclared (first use in this function)
```
