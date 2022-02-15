From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Tue, 15 Feb 2022 14:48:19 +0000
Message-ID: <3382.c1040360636@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-1040360636
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this too. Setting `CURL_CA_BUNDLE=/etc/ssl/certs/ca-bundle.crt` did solve the problem, but is a really annoying thing to have to do just to run `curl`.
