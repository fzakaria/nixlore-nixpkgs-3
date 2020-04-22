From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Wed, 22 Apr 2020 21:05:13 +0000
Message-ID: <66366.c618040120@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-618040120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk if you want to use venv, please take a look at https://github.com/NixOS/nixpkgs/issues/85791#issuecomment-617961269 . This will likely solve a lot of your issues. I think I'll make a video on how to setup a venv environment in a nix environment.
