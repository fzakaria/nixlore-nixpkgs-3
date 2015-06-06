From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: Set modulePath to the path to NixOS modules
Date: Sat, 06 Jun 2015 22:26:07 +0000
Message-ID: <8189.c109654555@nixpkgs.nixlore.dev>
In-Reply-To: <8189@nixpkgs.nixlore.dev>
References: <8189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8189#issuecomment-109654555
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry! I fired this off before leaving for a family trip, I didn't mean to hold up your work just put this out there as a possibility! The idea would be that instead of taking `modulePath` as an argument to your module, you can just refer to `modulePath` (or `builtins.modulePath`) in each module. This bypasses module arguments all together.
