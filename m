From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request] Gradle (auto) completion
Date: Tue, 24 Jul 2018 14:24:26 +0000
Message-ID: <42799.c407425265@nixpkgs.nixlore.dev>
In-Reply-To: <42799@nixpkgs.nixlore.dev>
References: <42799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42799#issuecomment-407425265
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I installed `gradle-completion-1.3.1` on Arch Linux `4.14.56-1-lts #1 SMP Tue Jul 17 20:11:42 CEST 2018 x86_64 GNU/Linux`, but whenever I go into any Gradle-based project it doesn't work – as it works in macOS when I install it using Brew. It just doesn't discover, nor auto-completes any of the (currently available) tasks.

Maybe it's not getting sourced into the shell? I do have `bash-completion-2.8` also installed, not sure if that's an impediment (or not):

```shell
[gorre@uplink ~]$ nix-env -q
bash-completion-2.8
dep-0.4.1
flatpak-builder-0.99.3
git-2.18.0
gradle-completion-1.3.1
hugo-0.42.1
jq-1.5
netstat-1003.1-2008
nix-2.0.4
nmap-7.70
```
