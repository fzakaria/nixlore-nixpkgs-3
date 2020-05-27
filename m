From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: 1116 -> 2020; sublime-merge-dev: 1115 -> 2011
Date: Wed, 27 May 2020 16:31:22 +0000
Message-ID: <88952.c634784385@nixpkgs.nixlore.dev>
In-Reply-To: <88952@nixpkgs.nixlore.dev>
References: <88952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88952#issuecomment-634784385
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the logic for allowing overrides if it was a library removal or something, but since it's just the addition of a new library it shouldn't prevent anyone from overriding without issues even without the conditional. I think it's best to keep the change simple and remove the conditional.
