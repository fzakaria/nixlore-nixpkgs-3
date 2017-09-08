From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: correct default ssh client path
Date: Fri, 08 Sep 2017 18:23:45 +0000
Message-ID: <29084.r61583947@nixpkgs.nixlore.dev>
In-Reply-To: <29084@nixpkgs.nixlore.dev>
References: <29084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29084#pullrequestreview-61583947
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you change the existing `patchPhase` to `postPatch` and include this snippet in there it should work.
