From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 7.1 -> 7.3 and move to Qt5
Date: Thu, 19 Oct 2017 06:20:00 +0000
Message-ID: <30539.c337810613@nixpkgs.nixlore.dev>
In-Reply-To: <30539@nixpkgs.nixlore.dev>
References: <30539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30539#issuecomment-337810613
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very similar log in my case, and no globe.
```
[grwlf@greyblade ~ ]$ google-earth 

** (googleearth-bin:20832): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/grwlf/.drirc: No such file or directory.
libGL: pci id for fd 9: 8086:0166, driver i965
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/tls/i965_dri.so
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/i965_dri.so
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/grwlf/.drirc: No such file or directory.
libGL: Using DRI3 for screen 0
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/grwlf/.drirc: No such file or directory.
```

Also, sometimes it shows a dialog saying that the application was not installed properly
