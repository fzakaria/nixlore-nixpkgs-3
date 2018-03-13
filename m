From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd is out of date.
Date: Tue, 13 Mar 2018 18:17:33 +0000
Message-ID: <36918.c372767029@nixpkgs.nixlore.dev>
In-Reply-To: <36918@nixpkgs.nixlore.dev>
References: <36918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36918#issuecomment-372767029
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno Regarding the PAM fixes: I can't a mention in the NEWS file of systemd. Are they critical? Should we backport this to 18.03?

Otherwise the changelog looks fine to me, even for a 18.03 backport.

To update systemd a new branch has to be created on our systemd fork with all our patches rebased to the current tag. This is pretty easy and I can do it if required.
