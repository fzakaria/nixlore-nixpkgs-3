From: "neongreen" <neongreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Sat, 11 Apr 2020 14:13:35 +0000
Message-ID: <73919.c612430526@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-612430526
X-GitHub-Login: neongreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This said, "Making dontStrip work only sometimes" might be bad. Is there any other way to remove those `-g`-inserted paths without removing any other useful information added by `-g`?
