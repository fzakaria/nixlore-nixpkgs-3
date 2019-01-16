From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: use system-sendmail instead of sendmailPath
Date: Wed, 16 Jan 2019 16:17:32 +0000
Message-ID: <54049.c454839917@nixpkgs.nixlore.dev>
In-Reply-To: <54049@nixpkgs.nixlore.dev>
References: <54049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54049#issuecomment-454839917
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc `system-sendmail` is unrelated to `systemd`, it's a script defined at https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/mail/system-sendmail/default.nix#L4-L15 , introduced with discussion at https://github.com/NixOS/nixpkgs/pull/49228 (basically, it sucks, but there are little better alternatives)
