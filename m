From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSChrootEnv requires root, possibly unnecessarily
Date: Thu, 10 Dec 2015 21:43:12 +0000
Message-ID: <11559.c163757986@nixpkgs.nixlore.dev>
In-Reply-To: <11559@nixpkgs.nixlore.dev>
References: <11559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11559#issuecomment-163757986
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've left `buildFHSChrootEnv` because it has somewhat different semantics -- its sandboxes persist between runs and may be entered multiple times simultaneously. I don't know if anyone has a usecase for this, though.
