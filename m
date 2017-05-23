From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python says it cannot find SetupTools
Date: Tue, 23 May 2017 06:39:11 +0000
Message-ID: <25984.c303304392@nixpkgs.nixlore.dev>
In-Reply-To: <25984@nixpkgs.nixlore.dev>
References: <25984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25984#issuecomment-303304392
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: In technical terms, I was thinking just iterating over $NIX_PROFILES in sitecustomize.py and appending $profile/lib/python2.7/site-packages to sys.path (as appropriate for each interpreter).
