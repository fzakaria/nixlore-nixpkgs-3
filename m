From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk8 compile statically
Date: Tue, 04 Aug 2020 16:14:47 +0000
Message-ID: <85902.r460966178@nixpkgs.nixlore.dev>
In-Reply-To: <85902@nixpkgs.nixlore.dev>
References: <85902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85902#pullrequestreview-460966178
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Compiled openjdk8 using `static = true` and it worked just fine on my laptop (although it took some time :smile: as to be expected). Also tested out resulting `java` and `javac` binaries with a simple hello world program. LGTM :+1:

Reviewed-by: skykanin <skykanin@users.noreply.github.com>
