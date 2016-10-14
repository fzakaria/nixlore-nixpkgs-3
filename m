From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Fri, 14 Oct 2016 15:55:56 +0000
Message-ID: <19081.c253842171@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-253842171
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gstreamer: then I think it will be better to leave gstreamer changes to later, independently of gnome.
- vte: it could be done by an override, perhaps near the termite package. The point of the patch is that upstream (i.e. gnome devs) refuse to expose the API that termite needs. EDIT: it's partly due to history, as IIRC we originally only had one vte version for all cases (which included this patch).
- xserver: I know of no particular use case for changing these options (but there may be some users of those around nixos.org). I know too little about all that &ndash; I didn't have an idea that the display manager could add some options in there...
