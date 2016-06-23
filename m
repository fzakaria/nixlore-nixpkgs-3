From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: Allow guile extension language as an optional feature
Date: Thu, 23 Jun 2016 12:50:44 +0000
Message-ID: <16448.c228039844@nixpkgs.nixlore.dev>
In-Reply-To: <16448@nixpkgs.nixlore.dev>
References: <16448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16448#issuecomment-228039844
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if pkg-config is used anything when building without guile support?

BTW, this isn't a mass rebuild, as we still default to 4.1. (I don't know why.)
