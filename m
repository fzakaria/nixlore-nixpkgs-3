From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Thu, 19 Apr 2018 15:55:27 +0000
Message-ID: <37703.c382788153@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-382788153
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if this is a new enough version, that means that your system still
needs the wrapper.

You could install by using
`nix-env -iA libreoffice.libreoffice`
which should give you the same executable as you have launched after
inspecting the wrapper script.
