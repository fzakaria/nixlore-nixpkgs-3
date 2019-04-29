From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Mon, 29 Apr 2019 20:47:29 +0000
Message-ID: <60417.c487737951@nixpkgs.nixlore.dev>
In-Reply-To: <60417@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#issuecomment-487737951
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm with @dtzWill on this. If the binary requires another to run, we should wrap it with `wrapProgram`.
