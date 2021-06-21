From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for fail-safe rollback feature
Date: Mon, 21 Jun 2021 11:54:59 +0000
Message-ID: <65477.c864972709@nixpkgs.nixlore.dev>
In-Reply-To: <65477@nixpkgs.nixlore.dev>
References: <65477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65477#issuecomment-864972709
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently almost screwed up an otherwise very nice dev machine by forcing the removal of a virtualbox QT web view something something dependency which trickled down all the way to the most basic tools like `ls` and nix itself.

I was lucky that I was already using the machine for a while and some multiple months old environments I could boot to were still lying around on the disk.

I would be much more comfortable if I wouldn't need luck to undo stupid mistakes like that.
