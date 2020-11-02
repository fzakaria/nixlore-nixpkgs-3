From: "campones" <campones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.rtmp: v1.1.11 -> v1.2.0 & add support for gcc-7
Date: Mon, 02 Nov 2020 22:24:23 +0000
Message-ID: <32038.c720758704@nixpkgs.nixlore.dev>
In-Reply-To: <32038@nixpkgs.nixlore.dev>
References: <32038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32038#issuecomment-720758704
X-GitHub-Login: campones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello

just installed ubuntu 20.04 that apparently comes with gcc9  and I m stuck with the same issue.


/root/nginx-rtmp-module-master/ngx_rtmp_eval.c:160:17: error: this statement may fall through [-Werror=implicit-fallthrough=]
  160 |                 switch (c) {
      |                 ^~~~~~
/root/nginx-rtmp-module-master/ngx_rtmp_eval.c:170:13: note: here
  170 |             case ESCAPE:
      |             ^~~~
cc1: all warnings being treated as errors
make[1]: *** [objs/Makefile:1479: objs/addon/nginx-rtmp-module-master/ngx_rtmp_eval.o] Error 1
