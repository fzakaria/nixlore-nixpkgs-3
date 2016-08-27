From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dovecot requires mailUser and mailGroup for sieve
Date: Sat, 27 Aug 2016 01:29:07 +0000
Message-ID: <17702.c242887481@nixpkgs.nixlore.dev>
In-Reply-To: <17702@nixpkgs.nixlore.dev>
References: <17702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17702#issuecomment-242887481
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking in to fixing this. It looks like mailUser / mailGroup could default to cfg.user and cfg.group? I don't know why they are separate. Anyone know if that works?
