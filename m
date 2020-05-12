From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Tue, 12 May 2020 11:18:22 +0000
Message-ID: <85567.c627278286@nixpkgs.nixlore.dev>
In-Reply-To: <85567@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#issuecomment-627278286
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some thinking, I agree with @aanderse and https://github.com/NixOS/nixpkgs/pull/85567#issuecomment-626662085.

We shouldn't push something as drastical as this to users without some broader community discussion on the topic.

Even if we decide to do this, it should probably be done in a much more gradual approach - providing an option to enable sandboxing, encouraging users to test it, and only default it (if at all) when it has seen enough feedback. All together with a lot of communication, release notes etc.
