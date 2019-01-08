From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-osmosdr: 0.1.4 -> 4d83c60, Added support for Soapysdr
Date: Tue, 08 Jan 2019 13:51:36 +0000
Message-ID: <53646.c452305061@nixpkgs.nixlore.dev>
In-Reply-To: <53646@nixpkgs.nixlore.dev>
References: <53646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53646#issuecomment-452305061
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa: My personal opinion is that nixpkgs should only package released / stable upstream software. My thinking is that if a project, like osmosdr, has not produced a release in a long time, and the thinking is that users would benefit from getting the latest code, we should strive for making a release instead of working around it in nixpkgs. Think of other downstreams, if upstreams never release, all downstreams would eventually have to consider moving to unstable/unreleased code. And I think very few projects have a development process where _all_ commits to git master branch are stable enough to be safely distributed to a wider user base.

> The argument for upgrading would be that the latest stable is from 2014 and many new features have been implemented since then.

Then I would say that's a good argument for upstream to make a release :-)
