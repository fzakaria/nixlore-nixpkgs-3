From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 07 Apr 2017 15:45:13 +0000
Message-ID: <20576.c292573116@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-292573116
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

starting kmail in a clean nixos 17.03 gives this:
```
ERROR: Caught a segmentation fault while loading plugin file:
/nix/store/zz6zv5kq75h2d0ma7xg452wm1wbx7llx-gst-plugins-base-1.10.4//lib/gstreamer-1.0/libgsttypefindfunctions.so
```
