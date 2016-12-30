From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: a2ps not operational when installed
Date: Fri, 30 Dec 2016 15:21:30 +0000
Message-ID: <21521.c269783364@nixpkgs.nixlore.dev>
In-Reply-To: <21521@nixpkgs.nixlore.dev>
References: <21521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21521#issuecomment-269783364
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I let it default to letter unconditionally, since this is what `paperconf` (the command line utility) does as well. You can still override this decision by setting the `PAPERSIZE` environment variable.
