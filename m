From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gephi: garbled text
Date: Mon, 19 Mar 2018 10:50:36 +0000
Message-ID: <25639.c374171908@nixpkgs.nixlore.dev>
In-Reply-To: <25639@nixpkgs.nixlore.dev>
References: <25639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25639#issuecomment-374171908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fonts looks ugly I also recommend to set `_JAVA_OPTIONS` as follow in .zshrc/.bashrc:
```
export _JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=lcd -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel'
```

This enables antialiasing.
