From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargon2: 20171227 -> 20190702
Date: Thu, 18 Jul 2019 10:40:25 +0000
Message-ID: <65009.c512763649@nixpkgs.nixlore.dev>
In-Reply-To: <65009@nixpkgs.nixlore.dev>
References: <65009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65009#issuecomment-512763649
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see... looks like I needed to do a rebase on master as my last rebase has drifted far enough. Possible related to https://github.com/NixOS/nixpkgs/pull/54525 then as the error is:
```
qt.qpa.plugin: Could not find the Qt platform plugin "offscreen" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
```

Will look into when I get a chance.
