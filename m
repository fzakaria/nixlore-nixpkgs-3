From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improvements to the clementine package.
Date: Mon, 04 May 2015 10:09:41 +0000
Message-ID: <7640.c98664183@nixpkgs.nixlore.dev>
In-Reply-To: <7640@nixpkgs.nixlore.dev>
References: <7640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7640#issuecomment-98664183
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ttuegel,

yes this is exactly what I observed. With the spotify option set to false, Clementine seemed to
download the spotify lib and blob to `~/.config/Clementine/spotifyblob/version14-64bit/` and
display that it detected the spotify plugin in the setting page. With the previous expression,
simply compiling with the spotify option enabled was not enough, you also had to hit the download
button which anyway brought the whole `version14-64bit` package and told that it detected
spotify properly. I looked to the clementine documentation and it seem that it was all that
was required for the spotify package but as I had no _Premium Account_ I could no
log to go further in tests.
