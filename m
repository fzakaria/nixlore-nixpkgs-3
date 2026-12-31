From: "tobias-pocket" <tobias-pocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiormq: bump 9.6.4 -> 10.0.0
Date: Thu, 31 Dec 2026 07:25:42 +0000
Message-ID: <557968.c8247566900@nixpkgs.nixlore.dev>
In-Reply-To: <557968@nixpkgs.nixlore.dev>
References: <557968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557968#issuecomment-8247566900
X-GitHub-Login: tobias-pocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aiormq 9.6.4 was a mistakenly published release that upstream has yanked (mosquito/aiormq#229), and there is no 10.0.0 upstream; the current release is 7.2.8. #609730 updates aiormq to 7.2.8 and drops the pythonRelaxDeps that hid the mismatch with aio-pika (see #608543), so this PR can probably be closed in favour of it.
