From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] lxqt: 0.13.0 -> 0.14.0
Date: Mon, 11 Feb 2019 10:34:48 +0000
Message-ID: <55365.c462281604@nixpkgs.nixlore.dev>
In-Reply-To: <55365@nixpkgs.nixlore.dev>
References: <55365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55365#issuecomment-462281604
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Noticed also because of how they have their CMakeLists.txt set up, you have to add
```
substituteInPlace CMakeLists.txt \
      --replace "\''${LXQT_TRANSLATIONS_DIR}" "''${out}/share/lxqt/translations"
```
>to pretty much everything.

>This is not a blocker to merge but it would be a nice improvement if we didn't have to do that.
Possibly open an issue upstream with possible solutions.

This may be handled later.
