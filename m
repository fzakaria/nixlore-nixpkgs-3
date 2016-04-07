From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Thu, 07 Apr 2016 09:20:27 +0000
Message-ID: <9415.c206778812@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-206778812
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone given any thought to overriding `mesa` (or other packages depended upon for libGL and friends) in the user's local config with a version matching what the user has on their system?
I'm sure it's not quite as simple as this, but it does seem to fit quite neatly into the existing packaging framework.
