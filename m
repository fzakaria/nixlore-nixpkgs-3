From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs forever
Date: Thu, 29 May 2014 11:30:52 +0000
Message-ID: <2780.c44522904@nixpkgs.nixlore.dev>
In-Reply-To: <2780@nixpkgs.nixlore.dev>
References: <2780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2780#issuecomment-44522904
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An even better method might be to run:  `journalctl --since="-1h"`, to see the journal entries for the last 1 hour. This is easier than to guess how many lines you want to look at...
