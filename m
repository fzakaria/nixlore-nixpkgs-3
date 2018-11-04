From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase Virtualbox disk image size
Date: Sun, 04 Nov 2018 14:01:27 +0000
Message-ID: <46649.c435672201@nixpkgs.nixlore.dev>
In-Reply-To: <46649@nixpkgs.nixlore.dev>
References: <46649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46649#issuecomment-435672201
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is resizing an image really such a pain? 

```
VBoxManage modifyhd X.vdi --resize Y
```
