From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix: Server certificate is used as client certificate too
Date: Wed, 27 May 2020 12:11:22 +0000
Message-ID: <88817.c634618073@nixpkgs.nixlore.dev>
In-Reply-To: <88817@nixpkgs.nixlore.dev>
References: <88817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88817#issuecomment-634618073
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you file a PR fixing this?

You can add a release note entry, explaining how to get back to the old behaviour if someone is using this on purpose, but this really sounds like a bug.
