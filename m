From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how gtk themes and propagatedUserEnvPkgs work
Date: Sat, 10 Jun 2023 12:27:23 +0000
Message-ID: <73967.c1585646665@nixpkgs.nixlore.dev>
In-Reply-To: <73967@nixpkgs.nixlore.dev>
References: <73967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73967#issuecomment-1585646665
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TLATER Probably because no-one interested in this found time to do this yet.

If someone wants to resurrect https://github.com/NixOS/nixpkgs/pull/71079, it should probably be based on [RFC 42-style settings](https://github.com/NixOS/rfcs/pull/42) and modules for different GTK versions should be decoupled, as they are completely separate things.
