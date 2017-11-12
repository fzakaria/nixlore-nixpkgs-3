From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Sun, 12 Nov 2017 16:09:11 +0000
Message-ID: <16727.c343747659@nixpkgs.nixlore.dev>
In-Reply-To: <16727@nixpkgs.nixlore.dev>
References: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727#issuecomment-343747659
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel, I'm trying to use OpenJFX for Java development. When I run `javac Main.java`, OpenJFX is not found.

Do I understand correctly that the second snippet you linked to, can be used to make OpenJFX available for other Nix packages? But how do I tell OpenJDK (aka `javac`) in command-line where OpenJFX can be found?
