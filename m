From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quicklisp-to-nix` fails on the `cffi` module
Date: Tue, 10 Sep 2019 10:09:55 +0000
Message-ID: <68384.c529868335@nixpkgs.nixlore.dev>
In-Reply-To: <68384@nixpkgs.nixlore.dev>
References: <68384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68384#issuecomment-529868335
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Indeed, there is a difference between the system name and the "project" name, so maybe quicklisp-to-nix-system-info should be modified to take an optional argument, the name of the system.

It already takes the name of the system, and never cares about the name of the project.
