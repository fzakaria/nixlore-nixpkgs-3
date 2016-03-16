From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add option to skip flags for native optimizations
Date: Wed, 16 Mar 2016 04:15:27 +0000
Message-ID: <13941.c197144235@nixpkgs.nixlore.dev>
In-Reply-To: <13941@nixpkgs.nixlore.dev>
References: <13941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13941#issuecomment-197144235
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it seems I miss something but those flags are added to plain `g++`, so there's no `-m*=native` in the first place there.
