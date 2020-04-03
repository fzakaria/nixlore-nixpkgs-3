From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: fix missing dependency on setuptools
Date: Fri, 03 Apr 2020 19:17:21 +0000
Message-ID: <84128.c608614041@nixpkgs.nixlore.dev>
In-Reply-To: <84128@nixpkgs.nixlore.dev>
References: <84128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84128#issuecomment-608614041
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case you can pass `doCheck = false;` and include a comment explaining that tests aren't present.
