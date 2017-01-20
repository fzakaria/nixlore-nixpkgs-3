From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Fri, 20 Jan 2017 16:08:14 +0000
Message-ID: <21955.c274110002@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-274110002
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems about right, yes. `wrapProgram $1` is a short-hand for `mv $1 .$1-wrapped; makeWrapper .$1-wrapped $1`.
