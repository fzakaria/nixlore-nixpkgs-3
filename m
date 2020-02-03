From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Mon, 03 Feb 2020 02:50:10 +0000
Message-ID: <75885.r351999301@nixpkgs.nixlore.dev>
In-Reply-To: <75885@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#pullrequestreview-351999301
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. `nixpkgs-review` passes successfully, switched to it in my lab.

```
4 package marked as broken and skipped:
linuxPackages_4_4.asus-wmi-sensors linuxPackages_4_9.asus-wmi-sensors linuxPackages_hardkernel_4_14.asus-wmi-sensors linuxPackages
_hardkernel_latest.asus-wmi-sensors

12 package built:
linuxPackages-libre.asus-wmi-sensors linuxPackages.asus-wmi-sensors linuxPackages_4_14.asus-wmi-sensors linuxPackages_4_19.asus-wm
i-sensors linuxPackages_5_5.asus-wmi-sensors linuxPackages_hardened.asus-wmi-sensors linuxPackages_latest-libre.asus-wmi-sensors l
inuxPackages_latest_hardened.asus-wmi-sensors linuxPackages_latest_xen_dom0.asus-wmi-sensors linuxPackages_testing_bcachefs.asus-w
mi-sensors linuxPackages_testing_hardened.asus-wmi-sensors linuxPackages_xen_dom0.asus-wmi-sensors
```

Reviewed-by: Frostman <Frostman@users.noreply.github.com>
