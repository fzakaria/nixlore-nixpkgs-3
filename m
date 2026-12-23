From: "yunhao94" <yunhao94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond{,-unstable}: fails to find essential fonts
Date: Wed, 23 Dec 2026 02:37:55 +0000
Message-ID: <475517.c7976668335@nixpkgs.nixlore.dev>
In-Reply-To: <475517@nixpkgs.nixlore.dev>
References: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517#issuecomment-7976668335
X-GitHub-Login: yunhao94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the fix works, though it's currently limited to the `lilypond-with-fonts` package. Moving this fix into `lilypond` would also resolve `lilypond-with-fonts` automatically with no changes required there.
