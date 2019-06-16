From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Sun, 16 Jun 2019 16:58:33 +0000
Message-ID: <49866.c502468582@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-502468582
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok.. I've managed to bump to 13.2.6 here: https://github.com/NixOS/nixpkgs/compare/master...johanot:ceph-13 .. But unfortunately it required applying the sledgehammer a couple of times again, removing two more cherrypy version checks. :( (https://github.com/johanot/nixpkgs/commit/153479459f0d7cd433d927804e8f53ed38c8ac6d)

Without hesitation I've deployed this branch to our production env. Will try to test it sufficiently during the coming week.
