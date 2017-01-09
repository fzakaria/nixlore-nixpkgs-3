From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load configuration files from global sysconfdir /etc
Date: Mon, 09 Jan 2017 06:56:17 +0000
Message-ID: <21648.c271220838@nixpkgs.nixlore.dev>
In-Reply-To: <21648@nixpkgs.nixlore.dev>
References: <21648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21648#issuecomment-271220838
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The travis-ci tests failed because of "No disk space left" and "size of logfile exceeded". So I think we don't need to worry about these failures.
