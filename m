From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torcs,nvidia -- libGL error: unable to load driver: swrast_dri.so
Date: Sun, 05 Nov 2017 16:56:49 +0000
Message-ID: <30749.c341987725@nixpkgs.nixlore.dev>
In-Reply-To: <30749@nixpkgs.nixlore.dev>
References: <30749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30749#issuecomment-341987725
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have the same issue with the package `factor-lang`
I'm also using NVidia drivers.

Program output:
```
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
The program 'factor' received an X Window System error.
This probably reflects a bug in the program.
The error was 'GLXBadContext'.
  (Details: serial 227 error_code 169 request_code 154 minor_code 6)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the --sync command line
   option to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

My system:
- System: NixOS 17.09.1989.a86c8599a4 (Hummingbird)
- Nix version: nix-env (Nix) 1.11.15
- Nixpkgs version: "17.09.1989.a86c8599a4"
- Sandboxing enabled: false
