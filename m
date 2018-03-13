From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xautolock: implement basic test to confirm functionality
Date: Tue, 13 Mar 2018 20:43:30 +0000
Message-ID: <36706.c372811723@nixpkgs.nixlore.dev>
In-Reply-To: <36706@nixpkgs.nixlore.dev>
References: <36706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36706#issuecomment-372811723
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed:

```
machine# [   18.543456] display-manager[642]: (WW) Falling back to old probe method for modesetting
machine# [   18.550807] display-manager[642]: (EE) open /dev/dri/card0: No such file or directory
machine# [   18.558055] display-manager[642]: (EE) No devices detected.
machine# [   18.563576] display-manager[642]: (EE)
machine# [   18.567755] display-manager[642]: Fatal server error:
machine# [   18.572923] display-manager[642]: (EE) no screens found(EE)
machine# [   18.578363] display-manager[642]: (EE)
machine# [   18.582023] display-manager[642]: Please consult the The X.Org Foundation support
machine# [   18.587597] display-manager[642]:    at http://wiki.x.org
machine# [   18.591699] display-manager[642]:  for help.
machine# [   18.595072] display-manager[642]: (EE) Please also check the log file at "/dev/null" for additional information.
machine# [   18.602529] display-manager[642]: (EE)
machine# [   18.605539] display-manager[642]: (EE) Server terminated with error (1). Closing log file.
machine# [   18.966152] display-manager[642]: Giving up.
machine# [   18.971057] display-manager[642]: slim: unable to connect to X server
```
