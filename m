From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 11:46:46 +0000
Message-ID: <33459.c355741780@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-355741780
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed.  I am also trying out a local build with

```
     darwin.apple_sdk.frameworks.SystemConfiguration
     darwin.apple_sdk.frameworks.JavaScriptCore
```

in the `buildInputs` this seems to build `libproxy` ok (including the pacrunner-webkit module).  I am checking to see if `webkitgtk` fails with duplicate symbols or something.
