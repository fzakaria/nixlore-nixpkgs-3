From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Wed, 05 Feb 2014 14:18:40 +0000
Message-ID: <1076.c34175372@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-34175372
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @offlinehacker @shlevy 
I have reintroduced `security.initialRootPassword` so it can be used just like in current nixpkgs to disable passwordless root access. I have also removed `shadow` from `systemPackages` if `mutableUsers` is false. I think this PR should be merged now.
