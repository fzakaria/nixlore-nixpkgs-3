From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3.22 breakage / feedback
Date: Thu, 10 Nov 2016 17:12:18 +0000
Message-ID: <19896.c259749340@nixpkgs.nixlore.dev>
In-Reply-To: <19896@nixpkgs.nixlore.dev>
References: <19896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19896#issuecomment-259749340
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still unable to boot into GNOME 3.22 desktop. On latest master branch (840f2987d181fb8e501ac7138b9d9e8fac605820) I get

```
17:56:03 [...]-gdm-3.22.0/libexec/gdm-x-session[3372]: Fatal server error:
17:56:03 [...]-gdm-3.22.0/libexec/gdm-x-session[3372]: (EE) xf86OpenConsole: Cannot open virtual console 7 (Permission denied)
[...]
17:56:03 [...]-gdm-3.22.0/libexec/gdm-x-session[3372]: (WW) xf86CloseConsole: KDSETMODE failed: Bad file descriptor
17:56:03 [...]-gdm-3.22.0/libexec/gdm-x-session[3372]: (WW) xf86CloseConsole: VT_GETMODE failed: Bad file descriptor
```

While this is happening, I'm stuck on a console with login prompt, but unable to login. It seems the prompt randomly misses some keystrokes, so I guess I'm not able to type my password correctly. The display (console) flickers, so I guess there is something bad going on.
