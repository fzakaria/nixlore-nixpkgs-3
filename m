From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs 1.45.2 transient failures
Date: Mon, 23 Mar 2020 14:49:33 +0000
Message-ID: <65471.c602645194@nixpkgs.nixlore.dev>
In-Reply-To: <65471@nixpkgs.nixlore.dev>
References: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471#issuecomment-602645194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann: I assume you got confused by the post saying
> Tests are now disabled in master.

as the commit 151f52bf96a only disabled the problematic (mmp) tests.
