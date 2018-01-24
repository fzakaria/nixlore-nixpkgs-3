From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Wed, 24 Jan 2018 20:25:52 +0000
Message-ID: <31714.c360262305@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-360262305
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing it exactly that way works on my system, seems like sandboxing is inconsistent.

That error should be resolved now (I think I introduced it by removing an old line I thought was redundant). Please pull and try again.
