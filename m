From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add nocaps option that turns Caps Lock into Control
Date: Tue, 04 Jun 2019 05:04:49 +0000
Message-ID: <61858.c498522437@nixpkgs.nixlore.dev>
In-Reply-To: <61858@nixpkgs.nixlore.dev>
References: <61858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61858#issuecomment-498522437
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so if we can't do it at runtime, we will need this approach. Please change the ```morePrePatch``` bit though and just do it as part of the prePatch phase.
