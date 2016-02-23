From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Last change in openSSH disables every public key type except DSA
Date: Tue, 23 Feb 2016 17:06:13 +0000
Message-ID: <13393.c187793915@nixpkgs.nixlore.dev>
In-Reply-To: <13393@nixpkgs.nixlore.dev>
References: <13393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13393#issuecomment-187793915
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a fix to order the default config before anything else. Can you check if that fixes the problem for you?
