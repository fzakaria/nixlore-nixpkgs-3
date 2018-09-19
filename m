From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: allow sasl_bind=yes in the LDAP driver.
Date: Wed, 19 Sep 2018 15:30:17 +0000
Message-ID: <46859.c422847912@nixpkgs.nixlore.dev>
In-Reply-To: <46859@nixpkgs.nixlore.dev>
References: <46859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46859#issuecomment-422847912
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Mic92, I didn't know that the C wrapper was already adding the right include flag. I've tested and updated a simplified commit.
