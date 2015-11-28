From: "robgssp" <robgssp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldap-client: don't break on test failures
Date: Sat, 28 Nov 2015 04:52:57 +0000
Message-ID: <11274.c160248571@nixpkgs.nixlore.dev>
In-Reply-To: <11274@nixpkgs.nixlore.dev>
References: <11274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11274#issuecomment-160248571
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, the tests look for an `ldap.js` file and some ssl keys that aren't in the repo. The tests are probably for personal use of the author.
