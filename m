From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter-dev: Crashes when building web app (ro filesystem)
Date: Mon, 26 Jun 2023 16:32:11 +0000
Message-ID: <85574.c1607830232@nixpkgs.nixlore.dev>
In-Reply-To: <85574@nixpkgs.nixlore.dev>
References: <85574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85574#issuecomment-1607830232
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce anymore.

```
cd $(mktemp -d)
flutter create test
cd test
flutter run -d chrome
```
works just fine.
