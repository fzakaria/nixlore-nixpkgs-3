From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-permissionedforms: rename from permissionedforms
Date: Fri, 01 Jan 2027 14:35:12 +0000
Message-ID: <609358.c8283313495@nixpkgs.nixlore.dev>
In-Reply-To: <609358@nixpkgs.nixlore.dev>
References: <609358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609358#issuecomment-8283313495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609358`
Commit: `b9be43c31498e1bbbaacf83038bbc15ef93dc2bf`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- python314Packages.permissionedforms

  ❌ 2 packages failed to build:

- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-localize

  ✅ 3 packages built:

- python314Packages.django-permissionedforms
- python314Packages.wagtail
- python314Packages.wagtail-factories

---

python314Packages.wagtail-modeladmin
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/4g71nv6l9gs4lp3f3bk13dbblxd90mn7-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/wagtail_modeladmin/wagtail_hooks.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14):
        flit_core&lt;4,&gt;=3.2
                wanted: &lt;4,&gt;=3.2
                found: 4.2.0</pre>
