From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: /etc/os-release is too large
Date: Tue, 18 Sep 2018 09:22:38 +0000
Message-ID: <46527.c422321426@nixpkgs.nixlore.dev>
In-Reply-To: <46527@nixpkgs.nixlore.dev>
References: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527#issuecomment-422321426
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also report this upstream? The file does not look that big too me:

```
  NAME=NixOS
  ID=nixos
  VERSION="19.03.git.15d6dca (Koi)"
  VERSION_CODENAME=koi
  VERSION_ID="19.03.git.15d6dca"
  PRETTY_NAME="NixOS 19.03.git.15d6dca (Koi)"
  HOME_URL="https://nixos.org/"
  SUPPORT_URL="https://nixos.org/nixos/support.html"
  BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
```
