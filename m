From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use pam_env to properly setup system-wide env
Date: Wed, 28 May 2014 12:52:37 +0000
Message-ID: <2692.c44401963@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692#issuecomment-44401963
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like it, and the name `environment.sessionVariables` as well. Will this not break things when switching to this configuration? I think maybe people will have to log out to have sudo behave the same?

:+1:
