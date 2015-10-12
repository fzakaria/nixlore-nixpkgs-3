From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channel hasn't updated for 14+ days
Date: Mon, 12 Oct 2015 16:39:50 +0000
Message-ID: <10353.c147456419@nixpkgs.nixlore.dev>
In-Reply-To: <10353@nixpkgs.nixlore.dev>
References: <10353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10353#issuecomment-147456419
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to restart those 40176 staging builds, but the Hydra web front-end can't do it. It constructs an SQL command that's too big for the database server to execute, and then all I get is "internal error".
