From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia driver 361.28 makes programs crash
Date: Tue, 15 Mar 2016 20:40:52 +0000
Message-ID: <13942.c197011268@nixpkgs.nixlore.dev>
In-Reply-To: <13942@nixpkgs.nixlore.dev>
References: <13942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13942#issuecomment-197011268
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed reverting the 3 latest commits for nvidia-x11 resolved the issue for me (bringing the driver back to 358.16).

```
git revert 36bad18d574305b6a99afb5b9bf59361e4883e14 8c6cf0ca7ca86e48891076b05444846174a36d1e 5b3c61ea5feaffb37546cf35bccf838c4534d678
```
