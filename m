From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Sun, 29 Nov 2015 05:02:29 +0000
Message-ID: <11301.c160371822@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-160371822
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny @jagajaga 

Pardon my still relative newness and not knowing your lingo yet. By adding a "generic input" of `extraThemes`, do you mean to replace the `theme ? "default"` input _parameter_? Do you mean for it to refer to a zip of the theme? What should it default to?

And what do you mean by a nix expression copying the file specified by `extraThemes`? What would it do with it then? What should be overridden? How would the user not write any nix at the same time as writing a Nix package override?

That's a lot of questions, I realize. Maybe you can point me to some examples?

Sorry I'm just having trouble seeing how to solve this generically when it's entirely likely each theme will be packaged differently.
