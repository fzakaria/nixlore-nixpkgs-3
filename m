From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: symlink apache configuration to /etc/httpd/httpd.conf for use in the apachectl command
Date: Sun, 02 Feb 2020 13:47:49 +0000
Message-ID: <77326.c581137233@nixpkgs.nixlore.dev>
In-Reply-To: <77326@nixpkgs.nixlore.dev>
References: <77326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77326#issuecomment-581137233
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @zimbatm this finally occurred to me as an alternative: https://github.com/NixOS/nixpkgs/compare/master...aanderse:apachectl?expand=1

Worth a PR to cleanup `/etc`?
