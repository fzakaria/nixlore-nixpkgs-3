From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 settings doesn't open anymore
Date: Tue, 13 Jun 2023 14:25:48 +0000
Message-ID: <63123.c1589424606@nixpkgs.nixlore.dev>
In-Reply-To: <63123@nixpkgs.nixlore.dev>
References: <63123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63123#issuecomment-1589424606
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related?

```
bash> gnome-control-center
10:25:11.6788                  Gtk[3268830]: WARNING: Theme parser error: gtk.css:5626:3-9: No property named "height"
10:25:11.7598 cc-firmware-security-panel[3268830]: WARNING: system bus not available: GDBus.Error:org.freedesktop.DBus.Error.LimitsExceeded: The maximum number of active connections for UID 1000 has been reached
**
cc-object-storage:ERROR:../shell/cc-object-storage.c:167:cc_object_storage_add_object: assertion failed: (G_IS_OBJECT (object))
Bail out! cc-object-storage:ERROR:../shell/cc-object-storage.c:167:cc_object_storage_add_object: assertion failed: (G_IS_OBJECT (object))
Aborted (core dumped)
```
