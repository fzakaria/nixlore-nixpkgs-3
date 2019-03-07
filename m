From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Thu, 07 Mar 2019 23:45:56 +0000
Message-ID: <57027.c470747066@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-470747066
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, probably fixed by bumping shared-mime-info, only thing I can think of that would affect that: https://gitlab.gnome.org/GNOME/gtksourceview/blob/master/testsuite/test-language.c#L147

Edit: nope, didn't fix it
