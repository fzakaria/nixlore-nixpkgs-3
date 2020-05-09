From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Sat, 09 May 2020 23:51:35 +0000
Message-ID: <85169.c626250875@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-626250875
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran inkscape from this PR and noticed a crash when trying to open the file-picker window (to open a file):

```
(org.inkscape.Inkscape:7308): GLib-GIO-ERROR **: 01:49:57.209: No GSettings schemas are installed on the system
```
