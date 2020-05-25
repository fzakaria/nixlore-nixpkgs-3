From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 25 May 2020 09:19:54 +0000
Message-ID: <83474.c633472940@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-633472940
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also added some documentation to the ACME section of the manual; I replaced the BIND section with it as suggested in #86347, since I think it'll probably be more appropriate for most users than running a full authoritative DNS server for their domains, and the manual is already quite long.

I don't think it would hurt to keep both. I propose to document `acme-dns` first, but keep the BIND docs in a separate section.
