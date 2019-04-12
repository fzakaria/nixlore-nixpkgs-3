From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Fri, 12 Apr 2019 20:55:47 +0000
Message-ID: <59179.c482720132@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-482720132
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke some of the binaries in #59090...
I misinterpreted the error when testing some of the binaries. I thought I just used it wrong parameters but turns out I broke some of them while making others work.
This PR (5041afc9690894f1a809ad6fc) fixes it.
