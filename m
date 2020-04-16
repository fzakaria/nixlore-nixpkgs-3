From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] futhark: stop wrapping the executable
Date: Thu, 16 Apr 2020 07:29:15 +0000
Message-ID: <85308.c614466553@nixpkgs.nixlore.dev>
In-Reply-To: <85308@nixpkgs.nixlore.dev>
References: <85308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85308#issuecomment-614466553
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original wrapping looks like it was in 0c25079958ac46f7438d2a90e837acf7c69a2ab9 by @basvandijk a year and a half ago.  I fiddled with the wrapping a little in 27f7cf2caded6afcfa55cc1e3a48f8ce9149186b a year ago.  Since then there has been no changes to it, but I added manpage building in 88c70b16b5355270f4b1e5b25fb637466b790da6, which may be what you remember.
