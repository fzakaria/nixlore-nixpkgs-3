From: "inexcode" <inexcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 21 Jan 2020 19:09:22 +0000
Message-ID: <76420.c576832832@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-576832832
X-GitHub-Login: inexcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, here it is:
```
name: example
description: App to test.
version: 1.0.0+1

environment:
  sdk: ">=2.1.0 <3.0.0"

dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^0.1.2
  chopper: ^2.0.0
  equatable: ^1.0.1
  moor_flutter: ^2.0.0
  bloc: ^3.0.0
  flutter_bloc: ^3.1.0
  flutter_cache_manager: ^1.1.3

dev_dependencies:
  flutter_test:
    sdk: flutter
  test: ^1.3.0
  bloc_test: ^3.0.0
  build_runner: ^1.0.0
  moor_generator: ^2.0.1
  chopper_generator: ^2.0.0

flutter:
  uses-material-design: true
```
