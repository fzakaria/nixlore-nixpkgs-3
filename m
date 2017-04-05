From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea.* should use bundled JRE and not system JRE
Date: Wed, 05 Apr 2017 05:35:00 +0000
Message-ID: <23115.c291759071@nixpkgs.nixlore.dev>
In-Reply-To: <23115@nixpkgs.nixlore.dev>
References: <23115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23115#issuecomment-291759071
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The JetBrains runtime https://github.com/JetBrains/jdk8u is a fork of OpenJDK, so hopefully we can package this up just by making some tweaks to our openjdk8 package.
