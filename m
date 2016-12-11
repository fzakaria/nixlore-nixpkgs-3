From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: added java and steam-run to documentation, removed patchelf info
Date: Sun, 11 Dec 2016 13:46:19 +0000
Message-ID: <21059.rc91856141@nixpkgs.nixlore.dev>
In-Reply-To: <21059.patch.b8984954ff0e@nixpkgs.nixlore.dev>
References: <21059@nixpkgs.nixlore.dev> <21059.patch.b8984954ff0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21059#discussion_r91856141
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -464,7 +464,6 @@ it. Place the resulting <filename>package.nix</filename> file into
>      or because they cannot be patched.The steps to launch a game
>      directly are:
>      <orderedlist>

Maybe we want to just drop this whole section on running the game directly? I can't think of a scenario when it would work better than when it is started from Steam itself; also, advertising manual `patchelf`ing (which would be required to run the game like this, but is a very hacky and non-trivial process) seems a bad idea.
