From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Tue, 09 Jun 2015 19:50:04 +0000
Message-ID: <3594.c110484506@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-110484506
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect some of the many transformations in there is/are expensive, as the kde expressions are built in a rather complex way.
