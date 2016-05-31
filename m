From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tox package broken
Date: Tue, 31 May 2016 17:38:52 +0000
Message-ID: <15224.c222763140@nixpkgs.nixlore.dev>
In-Reply-To: <15224@nixpkgs.nixlore.dev>
References: <15224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15224#issuecomment-222763140
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtualenv and tox don't isolate `PYTHONPATH`. How is this Nix fault? :)
