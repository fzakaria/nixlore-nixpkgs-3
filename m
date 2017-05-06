From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: introduce imap0, imap1
Date: Sat, 06 May 2017 12:11:47 +0000
Message-ID: <25543.c299635790@nixpkgs.nixlore.dev>
In-Reply-To: <25543@nixpkgs.nixlore.dev>
References: <25543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25543#issuecomment-299635790
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In lib/strings.nix we also have concatImapStrings and concatImapStringsSep that start counting at 1
