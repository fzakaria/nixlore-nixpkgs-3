From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio can't work with read-only sdk from nixstore
Date: Mon, 04 Jul 2016 12:27:27 +0000
Message-ID: <14903.c230279223@nixpkgs.nixlore.dev>
In-Reply-To: <14903@nixpkgs.nixlore.dev>
References: <14903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14903#issuecomment-230279223
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden thanks! I just discovered that in parallel too, by looking for `lib32`, seeing `build-fhs-chrootenv` among the results and "oh wait this looks familiar to that shell.nix thing" :)
