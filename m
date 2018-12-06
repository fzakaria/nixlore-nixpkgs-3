From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crashplan is broken
Date: Thu, 06 Dec 2018 11:11:19 +0000
Message-ID: <45735.c444836474@nixpkgs.nixlore.dev>
In-Reply-To: <45735@nixpkgs.nixlore.dev>
References: <45735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45735#issuecomment-444836474
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you have a look at the download:

```
trying https://web-eam-msp.crashplanpro.com/client/installers/CrashPlanSmb_6.7.0_1512021600670_4503_Linux.tgz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download CrashPlanSmb_6.7.0_1512021600670_4503_Linux.tgz from any mirror
cannot build derivation '/nix/store/lnsaiyhw828k9raifspcasrrncv6wpa0-CrashPlanSmb_6.7.0_1512021600670_4503.drv': 1 dependencies couldn't be built
```

It probably just needs an upgrade.
