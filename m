From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rox-filer: init at 2.11
Date: Fri, 02 Dec 2016 22:15:27 +0000
Message-ID: <20854.c264577127@nixpkgs.nixlore.dev>
In-Reply-To: <20854@nixpkgs.nixlore.dev>
References: <20854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20854#issuecomment-264577127
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@proteansec your version doesn't build the rox manual, that'd account for the difference. I like your approach to dealing with appdir better than the other version. Given that it also builds in a sandboxed environment, I'd be inclined to integrate this PR.
