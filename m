From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.jinja2: disable tests on 32bit systems
Date: Sun, 23 Feb 2020 20:26:58 +0000
Message-ID: <80888.c590112184@nixpkgs.nixlore.dev>
In-Reply-To: <80888@nixpkgs.nixlore.dev>
References: <80888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80888#issuecomment-590112184
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do we know if these are legitimate failures or not? the build system could be hardcoded to do a 64bit build
