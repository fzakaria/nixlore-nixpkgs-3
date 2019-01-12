From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-panel build doesn't include gobject-introspection files
Date: Sat, 12 Jan 2019 16:46:16 +0000
Message-ID: <53836.c453762191@nixpkgs.nixlore.dev>
In-Reply-To: <53836@nixpkgs.nixlore.dev>
References: <53836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53836#issuecomment-453762191
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, you're correct it should go in `nativeBuildInputs`.
