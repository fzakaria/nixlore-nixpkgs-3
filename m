From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to run applications depending on JavaFX?
Date: Fri, 16 Nov 2018 09:22:08 +0000
Message-ID: <50418.c439332219@nixpkgs.nixlore.dev>
In-Reply-To: <50418@nixpkgs.nixlore.dev>
References: <50418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50418#issuecomment-439332219
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC you have two options:
- Use the unfree Oracle version `oraclejre`/`oraclejdk` which comes with JavaFX
- Use the JetBrains fork of the OpenJDK `jetbrains.jdk` which comes with OpenJFX

For the standard `openjre`/`openjdk` we don’t have OpenJFX packaged.
