From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow overriding SSL library in Erlang
Date: Sun, 21 Jul 2019 17:56:40 +0000
Message-ID: <65233.c513574667@nixpkgs.nixlore.dev>
In-Reply-To: <65233@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233#issuecomment-513574667
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really necessary, you can just as well pass in a different version of OpenSSL in the `openssl` parameter. I don't think it's good to rename it, since Erlang probably expects something OpenSSL compatible.
