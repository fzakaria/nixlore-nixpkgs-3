From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs 1.45.2 transient failures
Date: Sun, 28 Jul 2019 13:42:16 +0000
Message-ID: <65471.c515763963@nixpkgs.nixlore.dev>
In-Reply-To: <65471@nixpkgs.nixlore.dev>
References: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471#issuecomment-515763963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, disable these individual tests.  It would be nice to know a bit more about these failures and/or work with upstream, but I currently won't have capacity for that.

Apparently it was not an _immediate_ blocker so far (it seemed like one restart typically worked around that), but I do believe we should resolve it somehow within a couple staging-next iterations.
