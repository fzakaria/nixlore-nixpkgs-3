From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: init at 4.8.0
Date: Fri, 03 Feb 2017 09:52:14 +0000
Message-ID: <22173.c277207130@nixpkgs.nixlore.dev>
In-Reply-To: <22173@nixpkgs.nixlore.dev>
References: <22173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22173#issuecomment-277207130
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure seems to be caused by `jdk` and `jre` defaulting to `jdk7` and `jre7` on darwin.
We now demand the 1.8 versions of `jdk` and `jre` explicitly
