From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dia crashes immediately after start-up
Date: Thu, 06 Feb 2014 18:49:49 +0000
Message-ID: <1691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1691
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone run `dia` successfully? When I try it, the tool almost immediately crashes:

```
$ dia

(dia:450): GLib-GObject-WARNING **: attempting to add an interface (DiaInteractiveRendererInterface) to class (DiaGdkRenderer) after class_init

** (dia:450): CRITICAL **: dia_renderer_set_size: assertion 'irenderer != NULL' failed

** (dia:450): CRITICAL **: dia_renderer_set_size: assertion 'irenderer != NULL' failed
Segmentation fault
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1691
