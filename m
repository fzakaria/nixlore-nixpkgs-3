From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils fails to build with assertion failures in check phase
Date: Fri, 09 Jan 2015 04:08:44 +0000
Message-ID: <5652.c69290815@nixpkgs.nixlore.dev>
In-Reply-To: <5652@nixpkgs.nixlore.dev>
References: <5652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5652#issuecomment-69290815
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually seems to be a test failure in gnulib.
This thread has some discussion: http://comments.gmane.org/gmane.comp.lib.gnulib.bugs/19067
