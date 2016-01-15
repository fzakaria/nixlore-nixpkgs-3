From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Fri, 15 Jan 2016 18:44:54 +0000
Message-ID: <12203.c172047948@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-172047948
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soon I'm also going to start generating the Emacs package expressions directly, instead of generating JSON. That will be a small improvement, at least, because the JSON undergoes some processing after it's imported. (That's not the reason I'm changing the package format; it's just a side effect.)
