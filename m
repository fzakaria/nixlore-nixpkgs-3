From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: replace ssmtp with system-sendmail
Date: Sat, 06 Apr 2019 12:56:45 +0000
Message-ID: <59056.c480502036@nixpkgs.nixlore.dev>
In-Reply-To: <59056@nixpkgs.nixlore.dev>
References: <59056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59056#issuecomment-480502036
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog if no real sendmail is installed the apache error logs simply output the error from system-sendmail.
