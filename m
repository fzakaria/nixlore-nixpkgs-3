From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mount a separate filesystem for /run/setuid-wrapper-dirs
Date: Sat, 18 Feb 2017 17:14:19 +0000
Message-ID: <18689.c280859585@nixpkgs.nixlore.dev>
In-Reply-To: <18689@nixpkgs.nixlore.dev>
References: <18689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18689#issuecomment-280859585
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this atop our fresh wrappers changes. It would be nice to have this merged in 17.03 to avoid having yet potentially _more_ compatibility code :D However, I can't test this myself now because of https://github.com/NixOS/nixpkgs/issues/22868. Can anyone try to run `tests.misc.x86_64-linux` and `test.installer.simple.x86_64-linux` on this?
