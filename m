From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Wed, 01 Jan 2020 18:39:07 +0000
Message-ID: <76420.c570074180@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-570074180
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've set that path which lets me build the project, but the build finishes with
```
Finished with error: Gradle build failed to produce an .apk file. It's likely that this file was generated under ./build, but the tool couldn't find it.
```

I get an apk which I could run, but it is not installed and started on my emulator.

There is an issue at flutter about this, it seems this is not related to the nixos build of flutter: https://github.com/flutter/flutter/issues/44796
