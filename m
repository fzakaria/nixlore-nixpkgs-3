From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fhs-chrootenv: XDG_RUNTIME_DIR needed for pulseaudio
Date: Sat, 14 Sep 2013 11:56:08 +0000
Message-ID: <962.c24443753@nixpkgs.nixlore.dev>
In-Reply-To: <962@nixpkgs.nixlore.dev>
References: <962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/962#issuecomment-24443753
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aristidb Ok clear. Now that I think of it, maybe I should also make an option allowing someone to specify which variables should be inherited beyond the ones that are always needed.

Having a more convenient wrapper would definitely also be something that makes our lives a lot easier. In fact, the best would be that somebody just picks Steam from its desktop without noticing at all that there is a special trick behind it. ;)
