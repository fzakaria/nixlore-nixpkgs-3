From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex2html: init at 1.98
Date: Tue, 18 Oct 2016 21:46:44 +0000
Message-ID: <19627.c254649090@nixpkgs.nixlore.dev>
In-Reply-To: <19627@nixpkgs.nixlore.dev>
References: <19627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19627#issuecomment-254649090
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @vbgl for your detailed review!  I think I've implemented all of your suggestions.  I essentially copied over what I saw in `ocamlPackages.calendar` initially; I must admit I don't know what `findlib` does, nor what `createFindlibDestdir` attribute controls (I did some source code reading, but it didn't really help), so your help is really well placed.
