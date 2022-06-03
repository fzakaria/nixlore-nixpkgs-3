From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of gnome2 package set
Date: Fri, 03 Jun 2022 19:11:09 +0000
Message-ID: <39976.c1146279871@nixpkgs.nixlore.dev>
In-Reply-To: <39976@nixpkgs.nixlore.dev>
References: <39976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39976#issuecomment-1146279871
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a few exceptions, yes. Note though that the list is incomplete, especially you are missing out on packages written using Gtk bindings (grep for gtk-sharp, gtkmm, etc. for these).

As much as I'd like to help with this, I'm still pretty burnt out after my (totally incomplete) libglade bulk removal. Therefore I won't do any mass removals until we have the proper infrastructure in place for doing them more easily. (I'm working on that part, but slowly and nothing to publicly show yet)
