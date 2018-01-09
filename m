From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ed: fix cross build
Date: Tue, 09 Jan 2018 20:58:08 +0000
Message-ID: <32489.c356411906@nixpkgs.nixlore.dev>
In-Reply-To: <32489@nixpkgs.nixlore.dev>
References: <32489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32489#issuecomment-356411906
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing this to be "CC=$CC" works, since the variable is set now.  Can you update your commit to do that instead? Once that's done, this is ready to go! :+1:

(Ping! ed` blocks a lot of things, and the way this is implemented won't cause non-cross rebuilds... )
