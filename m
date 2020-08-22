From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: avoid double-wrapping
Date: Sat, 22 Aug 2020 16:59:10 +0000
Message-ID: <88021.c678665063@nixpkgs.nixlore.dev>
In-Reply-To: <88021@nixpkgs.nixlore.dev>
References: <88021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88021#issuecomment-678665063
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if this is related, but xpra gives me these errors:
> 
> ```
>   File "/nix/store/pllrjhhf3swl1pmi5il945sr0lb2gzp9-xpra-4.0.2/bin/xpra", line 2
>     export PATH='/nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/bin:/nix/store/pllrjhhf3swl1pmi5il945sr0lb2gzp9-xpra-4.0.2/bin:/nix/store/c9w6ij5j1wjcvrzb12j4a4fvfzy1saf6-python3.8-numpy-1.19.1/bin:/nix/store/q24nzpj4lvzvvj2vkgywrsy1xyrskx1y-cairo-1.16.0-dev/bin:/nix/store/iid4kx5h4xw1c8zfl9hbls3w7wl1nc3k-freetype-2.10.2-dev/bin:/nix/store/kxcwjq4sd5iiqgiqp39zqs4pczb1i2kj-bzip2-1.0.6.0.1-bin/bin:/nix/store/im2q3xxm6swqqzmks0vylvyca0zq7jyr-libpng-apng-1.6.37-dev/bin:/nix/store/p6gkd5bc6rsi76mjjjp1zcqahfnnjbg2-fontconfig-2.13.92-bin/bin:/nix/store/f6949p636lzzqck6cvc5hb0gs188ydgi-expat-2.2.8-dev/bin:/nix/store/j81d3idny3bq1z465kbs48in466vws1i-glib-2.64.4-dev/bin:/nix/store/7nf8kal37yngkmb3m2xngfi7hhkf1hcl-gettext-0.21/bin:/nix/store/zgggvc0k23kb2k2vljprpcqmkwbchxwx-glib-2.64.4-bin/bin:/nix/store/q68r74xs1syjf8l4ll34izc6dl0zqxnb-gstreamer-1.16.2-dev/bin:/nix/store/p20m5gj8pf9zld2qls0v7q9c8dm22zy4-gst-plugins-base-1.16.2/bin:/nix/store/bsxg89rp0rc5piznkm5g7j9fv76nvsr9-linux-pam-1.3.1/bin:/nix/store/qwm4i75vvyi41pvzj6cxmwrvzbq7gl5y-opencv-4.3.0/bin'${PATH:+':'}$PATH
>            ^
> SyntaxError: invalid syntax
> ^C
> got signal SIGINT
> ```

I remember that, it looks like #41106 which I thought we fixed. can you elaborate on what derivation of xpra you are using and what commands you issued?
