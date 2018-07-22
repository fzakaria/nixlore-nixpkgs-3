From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add fetchclojar
Date: Sun, 22 Jul 2018 13:00:03 +0000
Message-ID: <43930.c406864865@nixpkgs.nixlore.dev>
In-Reply-To: <43930@nixpkgs.nixlore.dev>
References: <43930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43930#issuecomment-406864865
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth that's right. fetchMavenArtifact seems to be enough here.
I only noticed:
https://github.com/NixOS/nixpkgs/blob/1f779398c9a4ce43fab0d60141b6ae23892f684e/pkgs/development/java-modules/m2install.nix

But I don't get the logic of putting the maven jars to `$out/share/java` maybe it's fine. Allow my to test it, and if it's all good. I close the PR.

Thanks for the comment.
