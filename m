From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera crashes when saving an image
Date: Sun, 07 Oct 2018 07:06:54 +0000
Message-ID: <47968.c427631179@nixpkgs.nixlore.dev>
In-Reply-To: <47968@nixpkgs.nixlore.dev>
References: <47968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47968#issuecomment-427631179
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also crashed when uploading an image, it was just that this was the shortest repro. 

```
Fontconfig warning: "/etc/fonts/fonts.conf", line 146: blank doesn't take any effect anymore. please remove it from your fonts.conf
[28269:28269:1007/090331.206128:ERROR:sandbox_linux.cc(379)] InitializeSandbox() called with multiple threads in process gpu-process.

(opera:28240): GLib-GIO-ERROR **: 09:03:37.076: No GSettings schemas are installed on the system
Trace/breakpoint trap
```

I use Plasma5.
