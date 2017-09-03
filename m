From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome3.gpaste: Add GPaste service
Date: Sun, 03 Sep 2017 09:50:04 +0000
Message-ID: <28893.c326794986@nixpkgs.nixlore.dev>
In-Reply-To: <28893@nixpkgs.nixlore.dev>
References: <28893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28893#issuecomment-326794986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I think the module should work even outside of GNOME, setting the `sessionPath` should only be necessary for the GNOME Shell extension.
