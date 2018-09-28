From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: use isScript to safely check for shebang start
Date: Fri, 28 Sep 2018 15:10:21 +0000
Message-ID: <47446.c425467401@nixpkgs.nixlore.dev>
In-Reply-To: <47446@nixpkgs.nixlore.dev>
References: <47446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47446#issuecomment-425467401
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised it hasn't been more problematic as well, and I think we do that correctly elsewhere although don't remember where offhand.  Makes sense to change that as well so only rebuild all the things once but might end up tackling separately as it's less "obviously correct" ;).
