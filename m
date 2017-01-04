From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] openjdk : add version 6
Date: Wed, 04 Jan 2017 12:50:19 +0000
Message-ID: <21641.c270363369@nixpkgs.nixlore.dev>
In-Reply-To: <21641@nixpkgs.nixlore.dev>
References: <21641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21641#issuecomment-270363369
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build this version of jdk, we need the motif library (https://sourceforge.net/projects/motif/) at version 2.1 (not higher) but the only version in nixpkgs is 2.3.6.
I could add it within the openjdk package but I think it would be better in a separate package and so in a separate pull request.
What do you think ?
