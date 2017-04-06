From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stencyl Nix package?
Date: Thu, 06 Apr 2017 06:06:29 +0000
Message-ID: <24487.c292077746@nixpkgs.nixlore.dev>
In-Reply-To: <24487@nixpkgs.nixlore.dev>
References: <24487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24487#issuecomment-292077746
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 you're right, Stencyl comes with its own java executable. However, I ran into a problem using it -- I kept getting an error `no such file or directory` with no other information. Changing to `java` fixed that problem and started Stencyl. However, trying to build a game inside Stencyl fails due to a similar error when running the bundled `haxe` and `haxelib` executables: `no such file or folder` with no further information. I'm not sure how to move forward -- `callPackage_i686` doesn't affect the outcome either. Any thoughts?
