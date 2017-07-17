From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-bad: build gtksink plugin
Date: Mon, 17 Jul 2017 13:19:05 +0000
Message-ID: <27005.c315752993@nixpkgs.nixlore.dev>
In-Reply-To: <27005@nixpkgs.nixlore.dev>
References: <27005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27005#issuecomment-315752993
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So its 
```
$ nix-build -A gst_all_1.gst-plugins-bad
```
and not
```
$ nix-build -A gst-plugins-bad
```
