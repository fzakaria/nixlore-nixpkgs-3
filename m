From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloning from gogs over SSH complains about a missing store path
Date: Tue, 18 Sep 2018 21:07:30 +0000
Message-ID: <46867.c422555232@nixpkgs.nixlore.dev>
In-Reply-To: <46867@nixpkgs.nixlore.dev>
References: <46867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46867#issuecomment-422555232
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regenerating `.ssh/authorized_keys` through the admin console fixed my problem. And now I vaguely remember that this is a duplicate issue and we're stuck waiting on upstream to make changes to the CLI...
