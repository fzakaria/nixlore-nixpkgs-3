From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] symmetrica: 2.0 -> 3.0.1
Date: Fri, 13 Mar 2020 10:54:46 +0000
Message-ID: <82415.c598665005@nixpkgs.nixlore.dev>
In-Reply-To: <82415@nixpkgs.nixlore.dev>
References: <82415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82415#issuecomment-598665005
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler just noticed @worldofpeace has a travel notice up. Is this backport okay? Keep in mind that
- the release changes no functionality as far as I'm aware
- sage is symmetrica's only consumer and is broken without this update. I doubt anybody was using symmetrica directly.
- it would be possible to cherry-pick only the one bugfix that unbreaks sage, but that would probably leave other bugs and just be additional effort.
