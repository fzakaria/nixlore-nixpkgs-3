From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Sun, 12 Nov 2017 17:17:41 +0000
Message-ID: <16727.c343752237@nixpkgs.nixlore.dev>
In-Reply-To: <16727@nixpkgs.nixlore.dev>
References: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727#issuecomment-343752237
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dimatomp said:
> OpenJFX is installed by copying binaries to OpenJDK directory: in our case, it implies that one will have to merge OpenJFX and OpenJDK folders somehow (symlinks?).

Can't we solve this by copying the JAR files to `$out/share/java` as it is described in the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-language-java)?
