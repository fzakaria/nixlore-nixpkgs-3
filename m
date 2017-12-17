From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Sun, 17 Dec 2017 23:26:38 +0000
Message-ID: <32651.c352294565@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352294565
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nickbeljaev Thank you, I was finally able to reproduce the issue.

To reproduce:

- boot NixOS 17.09 (the issue does not occur on the `master` branch)
- run `solvespace`
- click `File` > `Open`

It exits as on the screenshot above.

@whitequark This must be a packaging issue, not a solvespace bug.
