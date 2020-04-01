From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-options-doc: fix string context issues
Date: Wed, 01 Apr 2020 23:44:42 +0000
Message-ID: <73966.c607543347@nixpkgs.nixlore.dev>
In-Reply-To: <73966@nixpkgs.nixlore.dev>
References: <73966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73966#issuecomment-607543347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in 513cec9b81a7c87682eb42af651798298f3f0311 and cab6b019b17881f42f618dcc9fce9341f1a6df81, backported to 20.03 in 9412ae37b08883d6a9d80ffafa8c6cde0a168726. Verified that jobsets now evaluate.
