From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Sat, 21 Jul 2018 10:01:49 +0000
Message-ID: <41792.c406785091@nixpkgs.nixlore.dev>
In-Reply-To: <41792@nixpkgs.nixlore.dev>
References: <41792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41792#issuecomment-406785091
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS options are only added when they add value, not when they just shadow the options provided by the tool. Providing all options is just code bloat and we will always be behind upstream.
