From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: align pkgname with attrname
Date: Wed, 02 Sep 2015 13:23:53 +0000
Message-ID: <9602.c137077255@nixpkgs.nixlore.dev>
In-Reply-To: <9602@nixpkgs.nixlore.dev>
References: <9602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9602#issuecomment-137077255
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think deciding between a plain and -full package variant is something only the user should do (nix should not guess).

After I figured out that I needed to install ffmpeg-full by attrname instead of what "command-not-found" told me, the next time I did "nix-env -u * --always" it reverted my ffmpeg-full package back to ffmpeg(!). That is definitely not user friendly.

@vcunat, @Fuuzetsu: Can I get two ACKs? :-)
