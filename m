From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Split paras by \n\n in option descriptions
Date: Sun, 02 Sep 2018 20:07:43 +0000
Message-ID: <45930.c417956413@nixpkgs.nixlore.dev>
In-Reply-To: <45930@nixpkgs.nixlore.dev>
References: <45930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45930#issuecomment-417956413
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
│ │ │ │ -relevant file to be invoked.
│ │ │ │ -
│ │ │ │ -See the description of the 'F' flag in the kernel docs
│ │ │ │ +relevant file to be invoked.</p><p>See the description of the 'F' flag in the kernel docs
│ │ │ │  for more details.
```
Nice:
```
│ │ │ │ -            </a></code></td></tr></table></dd><dt><span class="term"><a id="opt-boot.loader.grub.backgroundColor"></a><a class="term" href="options.html#opt-boot.loader.grub.backgroundColor"><code class="option">boot.loader.grub.backgroundColor</code></a></span></dt><dd><p>Background color to be used for GRUB to fill the areas the image isn't filling.
│ │ │ │ -
│ │ │ │ -</p><div class="note"><h3 class="title">Note</h3><p>
│ │ │ │ +            </a></code></td></tr></table></dd><dt><span class="term"><a id="opt-boot.loader.grub.backgroundColor"></a><a class="term" href="options.html#opt-boot.loader.grub.backgroundColor"><code class="option">boot.loader.grub.backgroundColor</code></a></span></dt><dd><p>Background color to be used for GRUB to fill the areas the image isn't filling.</p><div class="note"><h3 class="title">Note</h3><p>
```
I spot-checked the results with diffocsope, and everything looked good.

Nicely done!
