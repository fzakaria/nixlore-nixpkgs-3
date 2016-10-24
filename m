From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the packaged Bazel to 0.3.2, and also make it actually work.
Date: Mon, 24 Oct 2016 07:31:25 +0000
Message-ID: <19380.c255667674@nixpkgs.nixlore.dev>
In-Reply-To: <19380@nixpkgs.nixlore.dev>
References: <19380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19380#issuecomment-255667674
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhs-userenv/chroot-user.rb#L43 is where the error originates. @abbradar may know why.
