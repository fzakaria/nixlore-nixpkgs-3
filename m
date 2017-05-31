From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Move databases from /var/db to /var/lib for 17.09
Date: Wed, 31 May 2017 08:49:25 +0000
Message-ID: <26256.c305127006@nixpkgs.nixlore.dev>
In-Reply-To: <26256@nixpkgs.nixlore.dev>
References: <26256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26256#issuecomment-305127006
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like a "much pain, little gain" change. It will require a lot of ad hoc, risky scripts to move data directories, and will make rollbacks impossible.
