From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palemoon: 28.6.0.1 -> 28.7.0, drop hardeningDisable
Date: Fri, 23 Aug 2019 12:04:37 +0000
Message-ID: <66669.c524290039@nixpkgs.nixlore.dev>
In-Reply-To: <66669@nixpkgs.nixlore.dev>
References: <66669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66669#issuecomment-524290039
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce your error, nix-build succeeds in my VM. :slightly_frowning_face: 
![Screenshot_NixOS_19 03_2019-08-23_13:41:33](https://user-images.githubusercontent.com/23431373/63590393-f3179800-c5ab-11e9-89b6-31a1e28b6d46.png)

Can you give more details or the full build log? [Here's mine](https://github.com/NixOS/nixpkgs/files/3534291/palemoon-f096e5a46d89d3b4834732fd017fb27d85cc64b6.log), with the changes of this PR applied onto f096e5a46d89d3b4834732fd017fb27d85cc64b6. Should hopefully not have an effect on the result of `nix-build` on a local git clone, but here's the VM's system information as well just in case.

- system: `"x86_64-linux"`
- host os: `Linux 5.1.16, NixOS, 19.03.173068.9ec7625cee5 (Koi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.2.2`
- channels(root): `"nixos-19.03.173068.9ec7625cee5"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
