From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespot: init a 0.1.1
Date: Thu, 28 May 2020 18:14:24 +0000
Message-ID: <86105.c635512639@nixpkgs.nixlore.dev>
In-Reply-To: <86105@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105#issuecomment-635512639
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello, this is your CI speaking: 
```
@@ -1,6 +1,4 @@
 start_all()
 machine.wait_for_unit("librespot.service")
-machine.succeed(
-    "curl --insecure -L http://localhost:15353"
-)
+machine.succeed("curl --insecure -L http://localhost:15353")

would reformat /nix/store/l4n84hnrqb7mz6avrdzdff6imq4dhjla-nixos-test-driver-librespot/test-script
Oh no! 💥 💔 💥
1 file would be reformatted.
builder for '/nix/store/0xqvgxpa0anbzwwyqagp7ps8hbykggix-nixos-test-driver-librespot.drv' failed with exit code 1
cannot build derivation '/nix/store/kbhxvjgr9v1xkv9z7zzjy6cra093239l-vm-test-run-librespot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kbhxvjgr9v1xkv9z7zzjy6cra093239l-vm-test-run-librespot.drv' failed
```
