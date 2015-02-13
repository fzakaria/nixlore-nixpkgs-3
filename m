From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 5.4.2p1 -> 5.4.4p1
Date: Fri, 13 Feb 2015 09:04:51 +0000
Message-ID: <6325.c74224056@nixpkgs.nixlore.dev>
In-Reply-To: <6325@nixpkgs.nixlore.dev>
References: <6325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6325#issuecomment-74224056
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See travis failure:
```
gcc -DHAVE_CONFIG_H -I. -I..  -I../smtpd -I../openbsd-compat   -g -O2  -fPIC -DPIC -Wall -Wpointer-arith -Wuninitialized -Wsign-compare -Wformat-security -Wsizeof-pointer-memaccess -Wno-pointer-sign -Wno-unused-result -fno-strict-aliasing -fno-builtin-memset  -c -o event_asr_run.o event_asr_run.c
event_asr_run.c:24:17: fatal error: asr.h: No such file or directory
 #include <asr.h>
                 ^
compilation terminated.
make[2]: *** [event_asr_run.o] Error 1
```
