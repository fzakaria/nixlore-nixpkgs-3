From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi: 5.9.29 -> 5.10.17
Date: Thu, 14 Feb 2019 23:15:32 +0000
Message-ID: <55727.c463841443@nixpkgs.nixlore.dev>
In-Reply-To: <55727@nixpkgs.nixlore.dev>
References: <55727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55727#issuecomment-463841443
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F 5.10.12 seems to have disappeared:

```
trying https://dl.ubnt.com/unifi/5.10.12/unifi_sysvinit_all.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

```

According to their release notes, there's a [5.10.17](https://community.ubnt.com/t5/UniFi-Updates-Blog/UniFi-Network-Controller-5-10-17-Stable-has-been-released/ba-p/2676018) now. Could you update this PR?
