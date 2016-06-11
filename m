From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `gd` build on Darwin
Date: Sat, 11 Jun 2016 17:55:44 +0000
Message-ID: <16119.c225380446@nixpkgs.nixlore.dev>
In-Reply-To: <16119@nixpkgs.nixlore.dev>
References: <16119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16119#issuecomment-225380446
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, it's good practice to add build-only dependencies to `nativeBuildInputs`.
