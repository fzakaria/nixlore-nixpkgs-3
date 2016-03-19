From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distcc: 3.1 -> 2016-02-16
Date: Sat, 19 Mar 2016 21:53:41 +0000
Message-ID: <13932.c198792486@nixpkgs.nixlore.dev>
In-Reply-To: <13932@nixpkgs.nixlore.dev>
References: <13932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13932#issuecomment-198792486
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addressed both comments, and also added procps as a dep because `ps` is called at runtime by the new pump mode
