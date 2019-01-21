From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibmm: fix darwin build
Date: Mon, 21 Jan 2019 17:55:54 +0000
Message-ID: <54428.c456155629@nixpkgs.nixlore.dev>
In-Reply-To: <54428@nixpkgs.nixlore.dev>
References: <54428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54428#issuecomment-456155629
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the logs broke for some reason :(

> Maybe we should just use Cocoa GTK on Darwin.

Yeah, there aren't that many packages that use the x11 variant.
