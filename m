From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: python-2.7.17: 4 advisories
Date: Wed, 11 Dec 2019 08:38:49 +0000
Message-ID: <73675.c564436684@nixpkgs.nixlore.dev>
In-Reply-To: <73675@nixpkgs.nixlore.dev>
References: <73675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73675#issuecomment-564436684
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus Actually we want to deal with CVE-2015-5652 for good, as it would pop up again each 6 months until python-2.7 is finally retired.

And this is not only python. How about sth. like `meta.cve.wontfix = [ "CVE-2015-5652" "CVE-2017-17522" ] `  in the `.nix` file? Reasons for adding CVEs to this list can be given in the commit message.
