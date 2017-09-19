From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Tue, 19 Sep 2017 13:07:10 +0000
Message-ID: <29392.c330532988@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-330532988
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

I did some more tinkering and managed to make gdm display cursor. Unfortunately I have no idea how to fix it. These two messages stand out:

```
Sep 19 13:12:54 kaiser .gnome-shell-wr[997]: Failed to create backend: Unable to open display, DISPLAY not set
Sep 19 13:12:54 kaiser gnome-session[987]: gnome-session-binary[987]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Sep 19 13:12:54 kaiser gnome-session-binary[987]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Sep 19 13:12:54 kaiser gnome-session-binary[987]: Unrecoverable failure in required component org.gnome.Shell.desktop
Sep 19 13:12:54 kaiser gdm[914]: GdmDisplay: display lasted 0.994540 seconds
```

```
Sep 19 13:12:57 kaiser .gnome-shell-wr[1036]: Execution of main.js threw exception: JS_EvaluateScript() failed
Sep 19 13:12:57 kaiser gnome-session[1029]: gnome-session-binary[1029]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
```

Rest of the log: 
https://gist.github.com/jtojnar/965502b0ba657b265303a33bab9157ba
