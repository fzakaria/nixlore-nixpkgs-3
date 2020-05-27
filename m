From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmypaint: 1.6.0 -> 1.6.1
Date: Wed, 27 May 2020 21:36:06 +0000
Message-ID: <88183.r419626597@nixpkgs.nixlore.dev>
In-Reply-To: <88183@nixpkgs.nixlore.dev>
References: <88183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88183#pullrequestreview-419626597
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/88183
2 packages failed to build:
gimpPlugins.focusblur gimpPlugins.texturize

15 packages built:
gimp gimp-with-plugins gimpPlugins.exposureBlend gimpPlugins.fourier gimpPlugins.gap gimpPlugins.gimplensfun gimpPlugins.gmic gimpPlugins.lightning gimpPlugins.lqrPlugin gimpPlugins.resynthesizer gimpPlugins.ufraw gimpPlugins.waveletSharpen libmypaint mypaint ufraw
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
