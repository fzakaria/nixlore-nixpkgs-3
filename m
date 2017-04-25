From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Tue, 25 Apr 2017 14:29:49 +0000
Message-ID: <25057.c297048461@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-297048461
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, it seems like the change in the nixpkgs repo (with the passAsFile statements isn't even required.  I did adjust the nixops repo with the change from @dezgeg and that seems to be sufficient.

This means I can use the official nixpkgs repo and only need to patch the nixops repo.

The change as proposed by @dezgeg seems to work the magic!

Thanks for your kind support and for bearing here with me!

Kind regards,

Erik
