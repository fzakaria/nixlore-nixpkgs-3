From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Tue, 16 Jul 2019 18:13:20 +0000
Message-ID: <63898.c511927236@nixpkgs.nixlore.dev>
In-Reply-To: <63898@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#issuecomment-511927236
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at that script I still thing we should be wrapping it with `wrapProgram` like https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300844446.

Why didn't it work for you?
