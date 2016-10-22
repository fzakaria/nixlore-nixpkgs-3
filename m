From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Metasploit Update -- 3.3.1 -> 4.12.5
Date: Sat, 22 Oct 2016 18:12:38 +0000
Message-ID: <16256.c255544483@nixpkgs.nixlore.dev>
In-Reply-To: <16256@nixpkgs.nixlore.dev>
References: <16256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16256#issuecomment-255544483
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around that by creating a new Gemfile, where the only gem is the one you want to add.
If this gem is not on rubygems, you can also fetch it from git.

```
source "https://rubygems.org"

gem "yourgem"
```
