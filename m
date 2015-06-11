From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bring back `rubyLibs`, as people are still using it.
Date: Thu, 11 Jun 2015 15:00:36 +0000
Message-ID: <6580.c111164891@nixpkgs.nixlore.dev>
In-Reply-To: <6580@nixpkgs.nixlore.dev>
References: <6580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6580#issuecomment-111164891
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I unfortunately don't have the time to look into this (vacation), but I can see that a curated set of rubyLibs might be useful for packages that depend on one or more gem. With some additional effort we could run tests of these gems too. For packaging full Ruby applications, Bundix would be the way to go. Both approaches should share the same mechanism to package gems though.
