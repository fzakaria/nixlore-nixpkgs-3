From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: package "mfirstuc"
Date: Mon, 20 Jun 2016 12:34:30 +0000
Message-ID: <15829.c227129560@nixpkgs.nixlore.dev>
In-Reply-To: <15829@nixpkgs.nixlore.dev>
References: <15829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15829#issuecomment-227129560
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of the version of texlive currently in master, `mfirstuc` is included in `glossaries`. Therefore I see no reason to add it separately; moreover such individual updates seem a risk of introducing inconsistencies into our snapshot.
