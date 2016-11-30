From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell jni package needs cpphs on MacOS
Date: Wed, 30 Nov 2016 01:57:33 +0000
Message-ID: <20800.c263759968@nixpkgs.nixlore.dev>
In-Reply-To: <20800@nixpkgs.nixlore.dev>
References: <20800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20800#issuecomment-263759968
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly not sure: I just ran into the same problem as https://github.com/tweag/inline-java/issues/1 and followed the suggestion there which worked. Perhaps it's also possible to get the package building with Clang, but I'm not sure how to go about that.
