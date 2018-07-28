From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMaven: Check for authenticated attribute
Date: Sat, 28 Jul 2018 21:23:00 +0000
Message-ID: <44091.c408635697@nixpkgs.nixlore.dev>
In-Reply-To: <44091@nixpkgs.nixlore.dev>
References: <44091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44091#issuecomment-408635697
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My experience was that go-offline didn't always download everything you really needed, only an actual build would do that.

Yes, I found that. However, a newer version of `maven-dependency-plugin` seems to do a good enough job with `resolve-plugins` and `go-offline` that I can fix 95% of the problem by adding some dependencies that (admittedly) weren't specified in the `pom.xml` file anyway. I still can't get *everything* though.
