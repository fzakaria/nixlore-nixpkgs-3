From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound doesn't work properly: subwoofer not recognized
Date: Thu, 29 Nov 2018 17:23:52 +0000
Message-ID: <51037.c442920125@nixpkgs.nixlore.dev>
In-Reply-To: <51037@nixpkgs.nixlore.dev>
References: <51037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51037#issuecomment-442920125
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. I guess my real NixOS-specific issue is that `hdajackretask` doesn't work on NixOS, probably because it's looking for a tool in a place like `/bin` and not finding it there. But I'll open a different issue for this.
