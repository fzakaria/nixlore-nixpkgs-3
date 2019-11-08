From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: init at 1.5.60
Date: Fri, 08 Nov 2019 15:27:09 +0000
Message-ID: <71404.c551871301@nixpkgs.nixlore.dev>
In-Reply-To: <71404@nixpkgs.nixlore.dev>
References: <71404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71404#issuecomment-551871301
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this error in a xmonad desktop environment (no gnome) when I try to open image selection dialog:

```
(electron:14866): GLib-GIO-ERROR **: 15:25:23.928: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

Related: #50985 #55057
