From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locales broken on FHSUserEnv
Date: Mon, 25 Feb 2019 16:45:04 +0000
Message-ID: <56347.c467084779@nixpkgs.nixlore.dev>
In-Reply-To: <56347@nixpkgs.nixlore.dev>
References: <56347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56347#issuecomment-467084779
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been seeing these warnings as well, but I did not notice anything being broken. Might be related to `C.UTF-8`? What if you remove `LC_ALL` and `glibcLocales` and instead export `LANG=C.UTF-8`.
