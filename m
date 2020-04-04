From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop crashes when attempting to attach a file on KDE system
Date: Sat, 04 Apr 2020 09:12:02 +0000
Message-ID: <83544.c609000297@nixpkgs.nixlore.dev>
In-Reply-To: <83544@nixpkgs.nixlore.dev>
References: <83544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83544#issuecomment-609000297
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an electron program, it probably needs to be wrapped manually, the standard hook won't work.
