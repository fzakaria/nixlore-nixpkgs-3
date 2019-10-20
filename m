From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: handle circular test dependencies
Date: Sun, 20 Oct 2019 18:26:28 +0000
Message-ID: <63168.c544278390@nixpkgs.nixlore.dev>
In-Reply-To: <63168@nixpkgs.nixlore.dev>
References: <63168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63168#issuecomment-544278390
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh bump

I've seen the `otherpackage.overrideAttrs(oldAttrs: { doCheck = false; });` hack, but is there another solution to this?
