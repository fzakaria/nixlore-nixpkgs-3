From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5 activation scripts fails with unset/null XDG_CONFIG_HOME
Date: Wed, 26 Feb 2020 09:58:18 +0000
Message-ID: <80713.c591340735@nixpkgs.nixlore.dev>
In-Reply-To: <80713@nixpkgs.nixlore.dev>
References: <80713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80713#issuecomment-591340735
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elyhaka As far as I understand this is actually a workaround and not a real solution. iirc the suggested workaround was for a now fixed problem where plasma wouldn't start due to a hardcoded limit on env vars
