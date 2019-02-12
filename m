From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Tue, 12 Feb 2019 04:31:44 +0000
Message-ID: <53852.c462611619@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-462611619
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks easy enough. I propose we target 19.09 to deprecate this option in the NixOS systemd module with a warning and fix all of our modules until then.
