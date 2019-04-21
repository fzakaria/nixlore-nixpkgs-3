From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switchboard-plug-display: crashes when mirroring display
Date: Sun, 21 Apr 2019 20:35:36 +0000
Message-ID: <57775.c485280642@nixpkgs.nixlore.dev>
In-Reply-To: <57775@nixpkgs.nixlore.dev>
References: <57775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57775#issuecomment-485280642
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no issue with mirroring, but switchboard crashes, when it is opened (even in the overview) when i connect an external display to my notebook.
```
**
ERROR:linkedlist.c:1024:gee_linked_list_real_get: assertion failed: (index < this._size)
Aborted
```
Since it's the same error, it's probably also the same problem.

Hardware is a Lenovo ThinkPad X230 with intel integrated GPU.

---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172311.454eea84a75 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.172311.454eea84a75, nixos-hardware, nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
