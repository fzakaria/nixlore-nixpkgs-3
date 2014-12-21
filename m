From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unison: Use HTTPS, not HTTP
Date: Sun, 21 Dec 2014 09:34:39 +0000
Message-ID: <5417.c67764921@nixpkgs.nixlore.dev>
In-Reply-To: <5417@nixpkgs.nixlore.dev>
References: <5417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5417#issuecomment-67764921
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `fetchurl` uses "insecure" fetching AFAIK, because the hash of the result is checked anyway.
