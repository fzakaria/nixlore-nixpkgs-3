From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Password field of ddclient service is world-readable
Date: Tue, 12 Jul 2016 13:00:13 +0000
Message-ID: <16885.c232039629@nixpkgs.nixlore.dev>
In-Reply-To: <16885@nixpkgs.nixlore.dev>
References: <16885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16885#issuecomment-232039629
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, having a `password` (or other secret) field anywhere in NixOS modules/config feels like a bit of a no-no.
