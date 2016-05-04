From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: call /var/setuid-wrappers/sendmail instead of /usr/sbin/sendmail
Date: Wed, 04 May 2016 13:42:26 +0000
Message-ID: <15217.c216868477@nixpkgs.nixlore.dev>
In-Reply-To: <15217@nixpkgs.nixlore.dev>
References: <15217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15217#issuecomment-216868477
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes this feature NixOS only, which is unfortunate. Is it possible to parameterize the sendmail path or instead rely on setuid sendmail being in PATH?
