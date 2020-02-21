From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: better integration with systemd
Date: Fri, 21 Feb 2020 08:25:15 +0000
Message-ID: <53033.c589550026@nixpkgs.nixlore.dev>
In-Reply-To: <53033@nixpkgs.nixlore.dev>
References: <53033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53033#issuecomment-589550026
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using the following snippet: 

```
  networking.vswitches.vswitch.interfaces = {
     wlan0 = {};
     test = {
       vlan=100;
       type="internal";
     };
  };
```
