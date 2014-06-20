From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "tk wasn't installed properly"
Date: Fri, 20 Jun 2014 00:44:34 +0000
Message-ID: <3023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3023
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After compiling and running github.com/mozart/mozart2 on nixos, every time I wish to execute an Oz GUI program I get this error. The window renders correctly but there is no functionality when you use any of the widgets. I'd love to know how to point the program to /nix/store/bl9qynaxxlbhjjavr6awq6dlz1v0aabd-tk-8.5.15/lib/tk8.5/tk.tcl.

```
$ ozengine launcher.ozf components/editor/editor.fbp 
Tk Module: Tcl_AppInit failed: Can't find a usable tk.tcl in the following directories: 
    /nix/store/7b0lizzrq7z6z12skq4dr809jy83nfrm-tcl-8.5.7/lib/tcl8.5/tk8.5 /nix/store/7b0lizzrq7z6z12skq4dr809jy83nfrm-tcl-8.5.7/lib/tk8.5 /home/stewart/oz/lib/tk8.5 /home/stewart/lib/tk8.5 /home/stewart/oz/library



This probably means that tk wasn't installed properly.


Tk Module: --- tk_setPalette grey 
---  invalid command name "tk_setPalette"

---
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3023
