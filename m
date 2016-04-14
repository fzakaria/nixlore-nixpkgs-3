From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kdevelop5 beta 2
Date: Thu, 14 Apr 2016 11:18:20 +0000
Message-ID: <14638.c209887099@nixpkgs.nixlore.dev>
In-Reply-To: <14638@nixpkgs.nixlore.dev>
References: <14638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14638#issuecomment-209887099
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it fails with

> dev/lib/cmake/Qt5ScriptTools/Qt5ScriptToolsConfig.cmake:15 (message):
>   The imported target "Qt5::ScriptTools" references the file
>      "/nix/store/1aq378wxq4xilmkzkxnf6iqa54kmsc22-qtscript-5.5.1-dev/lib/libQt5ScriptTools.so.5.5.1"
>   but this file does not exist.  Possible reasons include:
> - The file was deleted, renamed, or moved to another location.
> - An install or uninstall procedure did not complete successfully.
> - The installation package was faulty and contained
>    "/nix/store/1aq378wxq4xilmkzkxnf6iqa54kmsc22-qtscript-5.5.1-dev/lib/cmake/Qt5ScriptTools/Qt5ScriptToolsConfig.cmake"
>   but not all the files it references.
