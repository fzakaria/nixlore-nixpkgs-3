From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-config-printer: update hash to really upgrade to 1.5.7
Date: Sat, 25 Jun 2016 20:17:17 +0000
Message-ID: <16483.c228568582@nixpkgs.nixlore.dev>
In-Reply-To: <16483@nixpkgs.nixlore.dev>
References: <16483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16483#issuecomment-228568582
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the closest thing to "check-symbolic.svg" in adwaita theme is "checkBOX-symbolic.svg":

```
$ find $(nix-build -A gnome3.adwaita-icon-theme) -name "check*symbolic.svg"
...
/nix/store/6dyfivfql3hlqdc0h5zbwvfgiz7lavv0-adwaita-icon-theme-3.18.0/share/icons/Adwaita/scalable/status/checkbox-symbolic.svg
```
