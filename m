From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: new packages ConnMan v1.20 and connman-ui
Date: Sun, 05 Jan 2014 00:16:36 +0000
Message-ID: <1456.c31592692@nixpkgs.nixlore.dev>
In-Reply-To: <1456@nixpkgs.nixlore.dev>
References: <1456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1456#issuecomment-31592692
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never used mkOverride before .. but I did some research.. if I understand everything ... something like this:

```
    networking = {
      useDHCP = mkDefault false;
      wireless.enable = mkDefault true;
      networkmanager.enable = mkDefault false;
    };
```

if not... tell me more :)
