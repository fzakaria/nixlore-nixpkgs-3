From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Mon, 02 May 2016 13:18:38 +0000
Message-ID: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comes from #11540 but is separated into this issue.
I installed NixOS unstable (16.03) on my Mac Mini 7,1 and have the following probem with it.

The Live CD wasn't able to provide me with WiFi. I guess the Live CD doesn't come with the needed drivers for my WiFI card (BCM4360 14e4:43a0) which are commercial :-( -> broadcom_sta
I resolved my problem by using an Ethernet connection, after the installation WiFi worked.
Would be nice if those could be packaged with the Live CD.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15162
