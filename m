From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Autologin issues after update
Date: Tue, 22 Jan 2019 17:44:50 +0000
Message-ID: <46912.c456493692@nixpkgs.nixlore.dev>
In-Reply-To: <46912@nixpkgs.nixlore.dev>
References: <46912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46912#issuecomment-456493692
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, the relevant config for me is 

```
services = {xserver = {
      displayManager.auto.enable = true;
      displayManager.auto.user = "hinton";
}; };
```
