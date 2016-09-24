From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.optionalString should accept null in addition to booleans
Date: Sat, 24 Sep 2016 20:12:45 +0000
Message-ID: <18841.c249385096@nixpkgs.nixlore.dev>
In-Reply-To: <18841@nixpkgs.nixlore.dev>
References: <18841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18841#issuecomment-249385096
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This becomes an overloaded term if you're checking for an option that has a boolean value but no default.
