From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 7.1 -> 7.3 and move to Qt5
Date: Wed, 18 Oct 2017 20:09:19 +0000
Message-ID: <30539.c337712877@nixpkgs.nixlore.dev>
In-Reply-To: <30539@nixpkgs.nixlore.dev>
References: <30539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30539#issuecomment-337712877
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same result for me - The app launches, but there's no globe.
![screenshot from 2017-10-18 16-07-39](https://user-images.githubusercontent.com/399718/31740198-93a59214-b41e-11e7-9083-8dd2602ccec8.png)

My machine is an Intel NUC6i7KYK.

I get this output in the shell:

```
libGL: screen 0 does not appear to be DRI2 capable
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/tls/swrast_dri.so
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/swrast_dri.so
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/chris/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/chris/.drirc: No such file or directory.
```
