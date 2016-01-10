From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some certificate servers in chromium became untrusted
Date: Sun, 10 Jan 2016 20:50:44 +0000
Message-ID: <12298.c170392953@nixpkgs.nixlore.dev>
In-Reply-To: <12298@nixpkgs.nixlore.dev>
References: <12298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12298#issuecomment-170392953
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I can confirm that I do not see that error using chromium 47.0.2526.106. I have been using it for over a week now and seems very stable.
I am unsure if a backport to stable is trivial because there has been a bit of work going on with chromium in unstable since the last release judging by the commits.
I guess you could test by downloading :
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium
and building it in your user environment. That is until the version is bumped.
Of course the bug could be originating from one of it's dependencies also.
You will be able to determine if the chromium package itself is causing the issue by testing the new version however.
