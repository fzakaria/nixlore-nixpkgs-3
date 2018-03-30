From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `host` fails on 18.03
Date: Fri, 30 Mar 2018 17:25:54 +0000
Message-ID: <38072.c377576045@nixpkgs.nixlore.dev>
In-Reply-To: <38072@nixpkgs.nixlore.dev>
References: <38072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38072#issuecomment-377576045
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `drill` and it seems to work fine on 18.03 and master.  
~~As for `host`, we could also try to apply the patch mentioned in the upstream bug: https://gitlab.isc.org/isc-projects/bind9/commit/e50849097a05ee3fc9e7357d4e238540cb076d22 .~~
Or use ldns ...

Edit: That patch only fixes part of the problem - I should have read the comments more carefully...
So I guess we'd better wait for upstream to sort this out.
