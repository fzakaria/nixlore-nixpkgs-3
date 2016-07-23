From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Assert when no window manager nor desktop manager are enabled.
Date: Sat, 23 Jul 2016 22:11:51 +0000
Message-ID: <11064.c234743450@nixpkgs.nixlore.dev>
In-Reply-To: <11064@nixpkgs.nixlore.dev>
References: <11064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11064#issuecomment-234743450
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) I’m not sure if it’s a good idea to limit the users with an assert. How about inserting a warning and calling it a day?
