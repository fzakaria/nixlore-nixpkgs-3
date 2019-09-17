From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: after upgrading to XFCE 4.14, themes no longer have effect
Date: Tue, 17 Sep 2019 19:48:07 +0000
Message-ID: <68977.c532373762@nixpkgs.nixlore.dev>
In-Reply-To: <68977@nixpkgs.nixlore.dev>
References: <68977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68977#issuecomment-532373762
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot_2019-09-17_15-46-41](https://user-images.githubusercontent.com/106511/65074212-5ce45100-d962-11e9-8fd7-ba187be423ce.png)

The only xfce related settings in my conf are:

```
  services.xserver.desktopManager.xfce4-14.enable = true;
...
  environment.systemPackages = with pkgs; [
...
    xfce4-14.thunar-volman
    xfce4-14.xfce4-cpufreq-plugin
    xfce.xfce4-cpugraph-plugin
    xfce4-14.xfce4-power-manager
    xfce4-14.xfce4-taskmanager
...
```

I also tried adding `xfce4-14.xfwm4-themes`; no effect.
