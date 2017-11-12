From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Sun, 12 Nov 2017 10:44:26 +0000
Message-ID: <31540.c343728044@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-343728044
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
root@nixos_laptop> ls -al /var && ls -al /var/lib/ntp
total 40
drwxr-xr-x  7 root root 3488 Nov 11 19:24 .
drwxr-xr-x 15 root root 4096 Nov 12 10:00 ..
drwxr-xr-x  4 root root 3488 Nov  9 23:20 db
dr-xr-xr-x  2 root root 3488 Oct 29 02:42 empty
drwxr-xr-x  8 root root 3488 Oct 29 02:53 lib
lrwxrwxrwx  1 root root    9 Nov 11 19:24 lock -> /run/lock
drwxr-xr-x  3 root root 3488 Oct 29 20:12 log
lrwxrwxrwx  1 root root    4 Nov 11 19:24 run -> /run
drwxrwxrwt  3 root root 3488 Nov 11 20:19 tmp
ls: cannot access '/var/lib/ntp': No such file or directory
```
