From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-control-center: Add mutter to dependencies
Date: Fri, 14 Jun 2019 17:10:48 +0000
Message-ID: <63124.c502191015@nixpkgs.nixlore.dev>
In-Reply-To: <63124@nixpkgs.nixlore.dev>
References: <63124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63124#issuecomment-502191015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need it for glib setup hook to add schemas (which are in subdirectory) there as well.
