From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add recursive directory substitution support to substituteAll
Date: Thu, 09 Oct 2014 09:56:03 +0000
Message-ID: <4145.c58487264@nixpkgs.nixlore.dev>
In-Reply-To: <4145@nixpkgs.nixlore.dev>
References: <4145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4145#issuecomment-58487264
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked it with a nightly job on a home server. Also fixed error handling. This is good to merge now, I think. Would it be good to split the second commit, as it is more "bug/mass-rebuild" and this doesn't require mass-rebuild anymore?
