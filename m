From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap sbt with $JAVA_HOME
Date: Fri, 07 Aug 2015 09:34:16 +0000
Message-ID: <9148.c128655857@nixpkgs.nixlore.dev>
In-Reply-To: <9148@nixpkgs.nixlore.dev>
References: <9148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9148#issuecomment-128655857
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're generating the sbt script anyway, creating a wrapper is overkill. Just add an `export JAVA_HOME=...` line to the script instead.
