From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperdex: blindly fix hashes of local dependencies
Date: Tue, 03 Nov 2015 15:57:16 +0000
Message-ID: <10807.c153397138@nixpkgs.nixlore.dev>
In-Reply-To: <10807@nixpkgs.nixlore.dev>
References: <10807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10807#issuecomment-153397138
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm OK with this but it might surprise people running hyperdex because the on-disk storage isn't updated automatically (manual migration required). But then I hope no one simply updates their system without testing!
