From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Thu, 02 Mar 2017 22:03:39 +0000
Message-ID: <8849.c283796957@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-283796957
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest Libsystem update I still get
```
Undefined symbols for architecture i386:
  "_res_9_init", referenced from:
      _GetAdaptersAddresses in iphlpapi_main.o
      _get_dns_suffix in iphlpapi_main.o
      _GetNetworkParams in iphlpapi_main.o
      _get_dns_server_list in iphlpapi_main.o
      _GetPerAdapterInfo in iphlpapi_main.o
      _get_dns_servers in iphlpapi_main.o
ld: symbol(s) not found for architecture i386
```
Need to tackle libresolv
