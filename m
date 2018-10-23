From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Httpbin problem with static directory
Date: Tue, 23 Oct 2018 05:38:17 +0000
Message-ID: <48853.c432099694@nixpkgs.nixlore.dev>
In-Reply-To: <48853@nixpkgs.nixlore.dev>
References: <48853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48853#issuecomment-432099694
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the source of this problem patch flask-common is no longer used in the latest httpbin package anyway.  https://github.com/kennethreitz/flask-common/issues/7#issuecomment-432106913
