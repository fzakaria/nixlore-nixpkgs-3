From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox fails to start
Date: Tue, 15 Dec 2015 14:57:15 +0000
Message-ID: <11728.c164788619@nixpkgs.nixlore.dev>
In-Reply-To: <11728@nixpkgs.nixlore.dev>
References: <11728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11728#issuecomment-164788619
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe if there is a libGL installed on your system, but not found by nixpkgs' dropbox, you can add a LD_LIBRARY_PATH="/usr/lib/.." to you shell profile (which would only override system libs with themselves)
