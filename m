From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tests: firefox: make more comprehensive
Date: Wed, 22 Mar 2017 14:50:47 +0000
Message-ID: <23924.c288423100@nixpkgs.nixlore.dev>
In-Reply-To: <23924@nixpkgs.nixlore.dev>
References: <23924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23924#issuecomment-288423100
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's some other problem:
```
machine# [    5.085679] display-manager[812]: (WW) Falling back to old probe method for modesetting
machine# [    5.086332] display-manager[812]: (EE) open /dev/dri/card0: No such file or directory
machine# [    5.086982] display-manager[812]: (EE) Screen 0 deleted because of no matching config section.
machine# [    5.087667] display-manager[812]: (II) UnloadModule: "modesetting"
machine# [    5.088207] display-manager[812]: (EE) Device(s) detected, but none match those in the config file.
machine# [    5.088881] display-manager[812]: (EE)
machine# [    5.089278] display-manager[812]: Fatal server error:
machine# [    5.089747] display-manager[812]: (EE) no screens found(EE)
machine# [    5.090261] display-manager[812]: (EE)
machine# [    5.090672] display-manager[812]: Please consult the The X.Org Foundation support
machine# [    5.091238] display-manager[812]:    at http://wiki.x.org
machine# [    5.091743] display-manager[812]:  for help.
machine# [    5.092154] display-manager[812]: (EE) Please also check the log file at "/dev/null" for additional information.
machine# [    5.092876] display-manager[812]: (EE)
machine# [    5.093309] display-manager[812]: (EE) Server terminated with error (1). Closing log file.
```
