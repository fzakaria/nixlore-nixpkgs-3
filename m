From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add xfce.thunar-dropbox-plugin
Date: Sun, 20 Sep 2015 01:23:04 +0000
Message-ID: <9935.c141723944@nixpkgs.nixlore.dev>
In-Reply-To: <9935@nixpkgs.nixlore.dev>
References: <9935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9935#issuecomment-141723944
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the commit message should have gone to contrib doc instead of taking example
on previous commits. Done.

Tests:
-  When dropbox daemon active, functionalities are added
  to right click on file and folders menu.
-  When dropbox daemon inactive, functionalities **not** added
  to menu.
-  Successfully copied a dropbox link.
-  Successfully moved a file to dropbox.

Note that in order to use, requires #9908 + env. var mentioned in pull request:

```
environment.variables.THUNARX_MODULE_DIR = "/run/current-system/sw/lib/thunarx-2";
```
