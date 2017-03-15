From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.pycassa: init at 1.11.2
Date: Wed, 15 Mar 2017 15:24:33 +0000
Message-ID: <23920.c286776941@nixpkgs.nixlore.dev>
In-Reply-To: <23920@nixpkgs.nixlore.dev>
References: <23920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23920#issuecomment-286776941
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I moved it to a dedicated file. Is this now an official convention? Is there a document that mentions this convention?

Regarding tests, no test is run. They require a cassandra server up and running (https://github.com/pycassa/pycassa/tree/master/tests).
