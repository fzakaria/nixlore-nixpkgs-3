From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Mon, 05 Oct 2015 23:01:04 +0000
Message-ID: <10231.c145692890@nixpkgs.nixlore.dev>
In-Reply-To: <10231@nixpkgs.nixlore.dev>
References: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231#issuecomment-145692890
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSSL is a fork that is api-compatible but has saner defaults. It's also much more lite-weight. Might be worth trying out. OpenSSL is defacto but not evolving as much.
