From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Mon, 19 Aug 2019 22:45:22 +0000
Message-ID: <66990.c522782382@nixpkgs.nixlore.dev>
In-Reply-To: <66990@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#issuecomment-522782382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes I believe that any terminal that wants #40878 feature (cwd in title and preserved across instances) needs this.

I would suggest to split it to a VTE module to make it easier to find.

> Do we need documentation?

Yeah, for the VTE stuff we probably should write something. Maybe I could add it to the “Creating a custom Freedesktop-like DE” chapter I am meaning to write for a manual.
