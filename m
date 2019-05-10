From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo.map: fix URL
Date: Fri, 10 May 2019 16:44:23 +0000
Message-ID: <61239.c491354410@nixpkgs.nixlore.dev>
In-Reply-To: <61239@nixpkgs.nixlore.dev>
References: <61239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61239#issuecomment-491354410
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

name inside fetchurl is not the attribute name for mkDerivation.
Let's keep fixing this through the original PR
