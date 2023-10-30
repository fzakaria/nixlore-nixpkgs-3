From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative partitioning with systemd-repart/growfs/makefs
Date: Mon, 30 Oct 2023 23:54:58 +0000
Message-ID: <87073.c1786223851@nixpkgs.nixlore.dev>
In-Reply-To: <87073@nixpkgs.nixlore.dev>
References: <87073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87073#issuecomment-1786223851
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was solved with general systemd-repart support introduce in https://github.com/NixOS/nixpkgs/pull/214396
growfs and makefs were already supported before. @Mic92 please re-open if you thought about something different.
