From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Sun, 02 Oct 2016 16:58:21 +0000
Message-ID: <19167.c250981727@nixpkgs.nixlore.dev>
In-Reply-To: <19167@nixpkgs.nixlore.dev>
References: <19167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167#issuecomment-250981727
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also propose prefix'ing several Java options to `java` to enable GTK backend by default -- this way it still can be overridden but gives much nicer user experience. I haven't done this yet though -- I'm interested in feedback on this idea first.
