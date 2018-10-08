From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC segfaults on opening of a file
Date: Mon, 08 Oct 2018 19:13:23 +0000
Message-ID: <45508.c427948129@nixpkgs.nixlore.dev>
In-Reply-To: <45508@nixpkgs.nixlore.dev>
References: <45508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45508#issuecomment-427948129
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting on release-18.03 points to d96ade368ca8cdebeb9b418c7bc23b54b20e20e7 ("vlc: 2.2.8 -> 3.0.3"). I find that weird, because I'm pretty sure I successfully ran VLC 3.x when it first hit NixOS 18.03.
