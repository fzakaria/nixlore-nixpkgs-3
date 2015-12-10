From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox lacks /share/applications/
Date: Thu, 10 Dec 2015 21:27:52 +0000
Message-ID: <11588.c163754501@nixpkgs.nixlore.dev>
In-Reply-To: <11588@nixpkgs.nixlore.dev>
References: <11588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11588#issuecomment-163754501
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought so too, but I'm unsure where should that go to be visible enough for users. I think that we may just rename `firefox` -> `firefox-original` and `firefoxWrapper` -> `firefox`, as we've done with Steam -- I've seen at least a couple of such questions asked on IRC and issues, and was one of the confused croud myself some time ago.

cc @wkennington @edolstra @ttuegel (I'm unsure who the real maintainer of `firefoxWrapper` is)
