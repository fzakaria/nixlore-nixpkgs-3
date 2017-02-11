From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: update launcher - WIP
Date: Sat, 11 Feb 2017 04:31:40 +0000
Message-ID: <22617.c279120501@nixpkgs.nixlore.dev>
In-Reply-To: <22617@nixpkgs.nixlore.dev>
References: <22617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22617#issuecomment-279120501
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get the "Illegal Instruction" error. Also, they've updated Minecraft_staging.tar.gz in-place and the new has is currently: 06yx7rcq4yl5ds2ccav8rqg6kv6dfy4zbgifzvgpf8cqn1rk3a0a

Error:

```
ryantm@laptop1 ~/p/nixpkgs (minecraft)$ minecraft
/nix/store/42yhvsr19z9rx3cgflja25gyjzk6syf6-minecraft-2.0.759/share/minecraft/.launcher-wrapped: unrecognized option '--type=zygote'
/nix/store/42yhvsr19z9rx3cgflja25gyjzk6syf6-minecraft-2.0.759/share/minecraft/.launcher-wrapped: unrecognized option '--no-sandbox'
/nix/store/42yhvsr19z9rx3cgflja25gyjzk6syf6-minecraft-2.0.759/share/minecraft/.launcher-wrapped: unrecognized option '--lang=en-US'
Illegal instruction
ryantm@laptop1 ~/p/nixpkgs (minecraft)$ /proc/self/exe: unrecognized option '--type=gpu-process'
/proc/self/exe: unrecognized option '--no-sandbox'
/proc/self/exe: unrecognized option '--window-depth=24'
```
