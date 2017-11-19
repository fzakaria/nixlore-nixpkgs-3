From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Sun, 19 Nov 2017 14:59:06 +0000
Message-ID: <16727.c345522824@nixpkgs.nixlore.dev>
In-Reply-To: <16727@nixpkgs.nixlore.dev>
References: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727#issuecomment-345522824
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should javafx work with oraclejdk? I have it installed with

```
  programs.java.enable = true;
  programs.java.package = pkgs.oraclejdk8;
```

I can see the javafx files in place but I'm still getting this error.

```
Caught: java.lang.NoClassDefFoundError: javafx/application/Application
java.lang.NoClassDefFoundError: javafx/application/Application
```
