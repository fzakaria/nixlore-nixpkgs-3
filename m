From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Thu, 19 Jun 2014 12:59:29 +0000
Message-ID: <1960.c46556665@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-46556665
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and chexxor have been discussing this for a while. We eventually came to the conclusion that we had to try a wiki solution that has a git mechanism for editing or adding more wiki pages. We eventually wanted to try `gitit`, since it used `pandoc` to allow the user to use pretty much whatever dang text markup format they wanted.

By using a git solution we could create a hydra processes that prepackages a specific gitit instance, that fetches it's wiki structure as a nixpkgs package. So the developers could then opt out of using a web-browser entirely and stick to their favourite text editor and the nixpkgs system. Also, since it's a dang nixpkgs package, you could install the wiki on a secure intranet with no access to the internet (please... can I haz this? I needs this :3).

I think this is the easiest way to bridge the gap between development and documentation. I wouldn't suggest making wiki a part of NixOS declarations, as we don't want to bloat up the definition sets to much, but to at least try a way of making it easier for both developers and users to update and add to the man pages.

Credit to Chexxor for research. He has been focusing on restructuring the wiki for some time now and has a lot of good stuff in the works on https://nixos.org/wiki/Main_Page_B that's taking a new approach to how the wiki is structured. But this kind of restructuring requires feedback from developers, especially at this point in time when there are a lot of new users (like me) and also a lot of new changes being made to the general approach behind nix (that's you guys).

So, big boy pants time: do you want to give developers the ability to post wiki docu in whatever text markup they want, through the process of which they already avidly use to post packages and updates to also post updates and new pages to the wiki?

http://gitit.net/
