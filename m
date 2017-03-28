From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeon-profile: init at 20161221
Date: Tue, 28 Mar 2017 16:17:20 +0000
Message-ID: <24359.c289823200@nixpkgs.nixlore.dev>
In-Reply-To: <24359@nixpkgs.nixlore.dev>
References: <24359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24359#issuecomment-289823200
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently after I rebased to current master it stopped working.
```
ldd ./result/bin/radeon-profile  | grep found
	libQt5PrintSupport.so.5 => not found
	libQt5Widgets.so.5 => not found
	libQt5Gui.so.5 => not found
	libQt5Network.so.5 => not found
	libQt5Core.so.5 => not found

```
Any idea?
