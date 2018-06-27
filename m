From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 08:20:03 +0000
Message-ID: <42631.c400584813@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400584813
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there is a now an explicity requirement for `glib` in our `buildInputs`:
```
/build/firefox-61.0/widget/gtk/nsPrintDialogGTK.cpp:36:10: fatal error: gio/gunixfdlist.h: No such file or directory
 #include <gio/gunixfdlist.h>
```
Running a test build right now.
