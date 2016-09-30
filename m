From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgrey: init at 1.36
Date: Fri, 30 Sep 2016 13:09:26 +0000
Message-ID: <18452.c250740140@nixpkgs.nixlore.dev>
In-Reply-To: <18452@nixpkgs.nixlore.dev>
References: <18452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18452#issuecomment-250740140
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I already guarded the case ^^
Still the privacy concern remains. A quick investigation (`less /var/postgrey/postgrey.db`) shows, that at least some metadata like sender/ip/receiver/timestamp tuples are there in plain text.
