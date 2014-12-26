From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: bump version and adopt it
Date: Fri, 26 Dec 2014 11:13:07 +0000
Message-ID: <5471.c68136615@nixpkgs.nixlore.dev>
In-Reply-To: <5471@nixpkgs.nixlore.dev>
References: <5471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5471#issuecomment-68136615
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading tarballs from github should be done with "fetchzip" (it handles tarballs too), because the dynamically generated archives from github tend to change from time to time (different compression etc.).
