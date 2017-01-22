From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Termite broken
Date: Sun, 22 Jan 2017 08:24:38 +0000
Message-ID: <22026.c274316746@nixpkgs.nixlore.dev>
In-Reply-To: <22026@nixpkgs.nixlore.dev>
References: <22026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22026#issuecomment-274316746
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the project homepage it requires a different version of the vte library: https://github.com/thestinger/vte-ng

If you package this one and add it as a dependency the package should work again.
