From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: imagemagick-6.9.9-34: 19 advisories
Date: Mon, 21 Oct 2019 19:40:53 +0000
Message-ID: <70099.c544674752@nixpkgs.nixlore.dev>
In-Reply-To: <70099@nixpkgs.nixlore.dev>
References: <70099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70099#issuecomment-544674752
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle: Thanks for locating the other CVE in the v6 repo. Got confused there for a sec. You are right wrt changes - there is quite a bunch; https://imagemagick.org/script/porting.php - it looks like version 6 still has around 2 years of support in it. 

I'd suggest then that any matters imagemagick 7 we should open a separate issue and here just make sure that we can find the appropriate commits for the CVEs in the v6 repo to confirm.
