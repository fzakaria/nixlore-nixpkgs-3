From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus does not work with any toolkit
Date: Sat, 01 Oct 2016 16:07:40 +0000
Message-ID: <19134.c250920514@nixpkgs.nixlore.dev>
In-Reply-To: <19134@nixpkgs.nixlore.dev>
References: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134#issuecomment-250920514
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ibus 1.5.13 under KDE 5. The desktop environment shouldn't make a difference, though, if all the environment variables are set correctly. In my case, they seem to be:

```
GTK_IM_MODULE=ibus
QT_IM_MODULE=ibus
XMODIFIERS='@im=ibus'
```

Is there something missing?
