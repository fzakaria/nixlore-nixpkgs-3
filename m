From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix loading dylibs through gobject on darwin
Date: Thu, 03 Oct 2019 05:00:01 +0000
Message-ID: <70304.c537787107@nixpkgs.nixlore.dev>
In-Reply-To: <70304@nixpkgs.nixlore.dev>
References: <70304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70304#issuecomment-537787107
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think it's safe to merge directly to master here as it mostly fixes already broken builds on darwin (gobject-introspection is about the same rebuild size as glib).
