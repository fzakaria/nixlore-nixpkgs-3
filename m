From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk fail (heap size error)
Date: Fri, 10 Aug 2018 11:31:09 +0000
Message-ID: <44354.c412056194@nixpkgs.nixlore.dev>
In-Reply-To: <44354@nixpkgs.nixlore.dev>
References: <44354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44354#issuecomment-412056194
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error message isn't a failure IIRC, see: https://github.com/NixOS/hydra/commit/0882519b108e8549ae19cac558888d81ff062893 it trades memory for time.
