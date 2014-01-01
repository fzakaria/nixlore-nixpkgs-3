From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Wed, 01 Jan 2014 21:27:01 +0000
Message-ID: <1407.c31430642@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31430642
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: I had some git merge/re-merge problems, but I think it should be ok now. The kippo.cfg has been moved to /etc/kippo.cfg

I had similar problems trying to make it a "standard" python package. I know this is not ideal, but should work for now. As I get more time, I'll move more of the path substitutions (/var/lib/kippo, /var/log/kippo, et. al.) into options and defaults.
