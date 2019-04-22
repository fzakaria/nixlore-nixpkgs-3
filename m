From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Mon, 22 Apr 2019 21:53:16 +0000
Message-ID: <55413.c485565603@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-485565603
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Thank you for reminding me, now that NixOS supports rustc > 1.32 its possible to start using the latest release of bitwarden. I have updated everything and added the newly introduced options to the module.

I have only tested it starting correctly and made sure the web interface was reachable, but I have not tested it thoroughly.
