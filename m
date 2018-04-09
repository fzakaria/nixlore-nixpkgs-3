From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: Add support for jpeg, png, more platforms
Date: Mon, 09 Apr 2018 10:22:32 +0000
Message-ID: <38119.c379705701@nixpkgs.nixlore.dev>
In-Reply-To: <38119@nixpkgs.nixlore.dev>
References: <38119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38119#issuecomment-379705701
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats weird, I just retried and it builds fine locally.

Hunk #5 is
```
-RTVI_HOME = /home/staff/cdtaylor/synergy/REL0.0
-RTVIINC = -I../librtvi
-RTVILIB = -L../librtvi -lrtvictrl.appc -letvi_lib_mcos.appc
+# RTVI_HOME = /home/staff/cdtaylor/synergy/REL0.0
+# RTVIINC = -I../librtvi
+# RTVILIB = -L../librtvi -lrtvictrl.appc -letvi_lib_mcos.appc
```
It would be nice to see that reject file, can you try to reproduce the failure?
