From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dovecot: add an option to enable mail_plugins
Date: Tue, 28 Jan 2020 19:16:44 +0000
Message-ID: <76739.c579409566@nixpkgs.nixlore.dev>
In-Reply-To: <76739@nixpkgs.nixlore.dev>
References: <76739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76739#issuecomment-579409566
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir As far as I can read no additional plugins are enabled by-default, which means that by default nothing changes. As such, I don't think an additional test is required? Though the more tests the better, it doesn't feel like something that would necessarily belong here.
