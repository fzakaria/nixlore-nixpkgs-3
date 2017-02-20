From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.openntpd: don't spam systemd journal
Date: Mon, 20 Feb 2017 20:57:24 +0000
Message-ID: <22903.c281179609@nixpkgs.nixlore.dev>
In-Reply-To: <22903@nixpkgs.nixlore.dev>
References: <22903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22903#issuecomment-281179609
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin: The log still goes to the journal. Systemd intercepts syslog messages.
