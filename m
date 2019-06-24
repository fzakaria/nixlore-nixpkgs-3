From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9 -> 1.14.0
Date: Mon, 24 Jun 2019 21:35:26 +0000
Message-ID: <63208.c505191078@nixpkgs.nixlore.dev>
In-Reply-To: <63208@nixpkgs.nixlore.dev>
References: <63208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63208#issuecomment-505191078
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish I had seen this before starting to work on https://github.com/NixOS/nixpkgs/pull/63616! Lots of good work here. We should merge the libtensorflow derivation with the tensorflow wheel build. Probably best to build both at the same time and then split it, to save build time.
