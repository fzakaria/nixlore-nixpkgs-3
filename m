From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sogo: init at 4.3.2
Date: Mon, 03 Feb 2020 23:18:16 +0000
Message-ID: <79175.c581666447@nixpkgs.nixlore.dev>
In-Reply-To: <79175@nixpkgs.nixlore.dev>
References: <79175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79175#issuecomment-581666447
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 What about a simple test that just checks whether sogod starts successfully and the login page is reachable with HTTP 200? Shouldn't require LDAP, IMAP, or SMTP
