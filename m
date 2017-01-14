From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: Fix sieve scripts
Date: Sat, 14 Jan 2017 18:17:37 +0000
Message-ID: <21864.c272642386@nixpkgs.nixlore.dev>
In-Reply-To: <21864@nixpkgs.nixlore.dev>
References: <21864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21864#issuecomment-272642386
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Dovecot recompile the sieve scripts based on their mtime or their content? With this change, all sieve files would have the same mtime.
