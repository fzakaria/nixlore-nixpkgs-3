From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: fix missing dependency on setuptools
Date: Fri, 03 Apr 2020 19:00:06 +0000
Message-ID: <84128.c608606872@nixpkgs.nixlore.dev>
In-Reply-To: <84128@nixpkgs.nixlore.dev>
References: <84128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84128#issuecomment-608606872
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh tests aren't found since it tries to run it after the installPhase and the tests aren't installed. How can I work around this?
