From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] ttrss service does not start
Date: Thu, 18 Jul 2019 16:22:30 +0000
Message-ID: <64312.c512887530@nixpkgs.nixlore.dev>
In-Reply-To: <64312@nixpkgs.nixlore.dev>
References: <64312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64312#issuecomment-512887530
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://stackoverflow.com/a/50033347) should probably work for you. So something along the lines of `sudo -u tt_rss pgsql "CONNECTION" -f ttrss_schema_pgsql.sql` I'm guessing.
