From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: init at 2.0.0
Date: Sat, 27 Apr 2019 23:36:19 +0000
Message-ID: <60346.c487327667@nixpkgs.nixlore.dev>
In-Reply-To: <60346@nixpkgs.nixlore.dev>
References: <60346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60346#issuecomment-487327667
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making this, I'm *very* interested!

I cherrypicked the commit on unstable, and when I ran ``carla`` I got:
```
  File "/nix/store/146pjlvrf3rwccpkbf5qkpc1mgh0laqb-carla-2.0.0/share/carla/carla", line 2
    export PATH='/nix/store/kimimvhimclyfzlncpg36zjni3wn70nq-python3-3.7.3/bin:/nix/store/a34f16h8ih6dvvr11fwfjbij0vck8zyq-python3.7-rdflib-4.2.2/bin:/nix/store/rpayih9fb4ms2wjvmyn6kp7kmsizim49-python3.7-setuptools-40.8.0/bin:/nix/store/p351a2bc6zvi4vicdrjwvj4ypls1cfsq-python3.7-pyliblo-0.10.0/bin:/nix/store/rlx99nx951mb919x96viv6hfr5hxa4l0-python3.7-PyQt-5.11.3/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
```
