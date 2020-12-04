From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: generate updateMicrocode
Date: Fri, 04 Dec 2020 18:16:53 +0000
Message-ID: <33018.c738939201@nixpkgs.nixlore.dev>
In-Reply-To: <33018@nixpkgs.nixlore.dev>
References: <33018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33018#issuecomment-738939201
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way or another, `updateMicrocode` needs to be enabled by default.  These updates fix security issues, there are probably a lot of NixOS users now that don't even know that they're running insecure microcode.

See also the discussion in https://github.com/NixOS/rfcs/pull/70
