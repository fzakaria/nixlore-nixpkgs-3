From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Glibc to 2.23
Date: Thu, 25 Feb 2016 12:53:42 +0000
Message-ID: <13104.c188776029@nixpkgs.nixlore.dev>
In-Reply-To: <13104@nixpkgs.nixlore.dev>
References: <13104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13104#issuecomment-188776029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore the above comment. (That patch is actually contained in 2.23.)

The situation with 2.23 and isnan is unclear to me. I suppose it will be better to choose 2.22 for the upcoming release. Shall I revert 59617de6d7f8a on staging?
