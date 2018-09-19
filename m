From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.editors: 2018-09-18
Date: Wed, 19 Sep 2018 13:00:53 +0000
Message-ID: <46866.c422793686@nixpkgs.nixlore.dev>
In-Reply-To: <46866@nixpkgs.nixlore.dev>
References: <46866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46866#issuecomment-422793686
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idea-ultimate and pycharm-professional work for me `result/bin/idea-ultimate` and `result/bin/pycharm-professional` with the usual GTK warnings 
```
(java:16308): Gtk-WARNING **: 08:55:13.496: Unable to locate theme engine in module_path: "adwaita",`
(java:16308): Gtk-WARNING **: 08:55:18.674: Default font does not have a positive size
```
 The only notable change I did was to set `_JAVA_AWT_WM_NONREPARENTING=1` in `environment.variables` for DWM.
