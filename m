From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: init at 0.5.0
Date: Sat, 09 Nov 2019 18:42:15 +0000
Message-ID: <73121.c552126170@nixpkgs.nixlore.dev>
In-Reply-To: <73121@nixpkgs.nixlore.dev>
References: <73121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73121#issuecomment-552126170
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If only we could set the home directory for the duration of the checkPhase, I think?

Thanks for the hint. I've added it as `preCheck` phase and the tests pass
