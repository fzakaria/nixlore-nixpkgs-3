From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Correct `wrapProgram` invocations
Date: Fri, 28 Apr 2017 18:00:41 +0000
Message-ID: <25183.c298066110@nixpkgs.nixlore.dev>
In-Reply-To: <25183@nixpkgs.nixlore.dev>
References: <25183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25183#issuecomment-298066110
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I see what happens. The patch passes those paths as arguments to `find` without verifying first that they actually exist. 😞 I'll revert in a minute ...
