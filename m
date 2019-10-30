From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.webtest fails to build
Date: Wed, 30 Oct 2019 07:46:58 +0000
Message-ID: <71824.c547776661@nixpkgs.nixlore.dev>
In-Reply-To: <71824@nixpkgs.nixlore.dev>
References: <71824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71824#issuecomment-547776661
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lzorkin did you read the commit message? The Python 2 version has been disabled. It won't be possible anymore to build Python 2 webtest, at least not until someone is willing to support it.

Given Python 2 is EOL many packaging are dropping Python 2 support and we're following along.
