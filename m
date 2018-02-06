From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dateparser: switch to parameterized and thereby fix Hydra test
Date: Tue, 06 Feb 2018 08:27:54 +0000
Message-ID: <34643.c363346842@nixpkgs.nixlore.dev>
In-Reply-To: <34643@nixpkgs.nixlore.dev>
References: <34643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34643#issuecomment-363346842
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good solution to me. While you're at it, could you also remove `Warning: ` after the `warn`
https://github.com/NixOS/nixpkgs/pull/34589/files#diff-2afbba83e1b14f9e0c304c769831a0e2R3842
