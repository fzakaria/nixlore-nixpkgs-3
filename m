From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bareos (15.2.1): assorted build issues?
Date: Thu, 02 Jun 2016 02:11:58 +0000
Message-ID: <15913.c223177666@nixpkgs.nixlore.dev>
In-Reply-To: <15913@nixpkgs.nixlore.dev>
References: <15913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15913#issuecomment-223177666
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like what is needed is removal of one of the compile-time flags and writing of a services/backup/bareos.nix file.

I'm happy to do both of these, I just wanted to make sure that I wasn't missing anything obvious before I start that somewhat mammoth (for me) task to push upstream.
