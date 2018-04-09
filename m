From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: Fix coercedTo check
Date: Mon, 09 Apr 2018 12:21:17 +0000
Message-ID: <36638.c379732668@nixpkgs.nixlore.dev>
In-Reply-To: <36638@nixpkgs.nixlore.dev>
References: <36638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36638#issuecomment-379732668
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now only the two uses of `coerceFunc` need to be reduced to one use somehow. Maybe with a carefully placed let-binding?
