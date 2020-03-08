From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Sun, 08 Mar 2020 17:09:52 +0000
Message-ID: <81833.c596227898@nixpkgs.nixlore.dev>
In-Reply-To: <81833@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#issuecomment-596227898
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @timokau , i don't touch that immediatly since it's the current behavior. i really think we would enjoy something like i said, but i'd like to listen people feeling.
```
wrap() {

  rarun2 setenv=APPIMAGE_SILENT_INSTALL=1 chdir="$APPDIR" program=./AppRun "$@"
}
```
