From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [16.09] wayland: revert global version back to 1.9 [-> staging]
Date: Sun, 02 Oct 2016 18:38:13 +0000
Message-ID: <19168.c250987234@nixpkgs.nixlore.dev>
In-Reply-To: <19168@nixpkgs.nixlore.dev>
References: <19168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19168#issuecomment-250987234
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, if it needs wayland > 1.9, that code path will eventually call something in the drivers that is not there if the drivers were not compiled with wayland 1.9.. As I said, this will only show at runtime.

@ttuegel I don't see how a seperate mesa for non nixos users will fix our issues?

The problems happened for nixos users as far as I remember. And only when they used different nixpkgs revisions for their system and their user env.
