From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Tue, 25 Apr 2017 12:10:15 +0000
Message-ID: <25057.c297010181@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-297010181
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI @domenkozar ,

I collected all garbage so now the rebuild takes a while.  As soon as it's done, I'll create a gist with the results.  You ment adding "--debug" to the file __init__.py right? (not the nixops --debug switch)
Or do I need to do both?  Adding --debug to the nixops deploy call generates a huge XML file.
