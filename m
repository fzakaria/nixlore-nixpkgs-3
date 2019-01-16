From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: 0.0.5 -> 0.0.8 [backport to release-18.09]
Date: Wed, 16 Jan 2019 01:44:04 +0000
Message-ID: <54018.c454619320@nixpkgs.nixlore.dev>
In-Reply-To: <54018@nixpkgs.nixlore.dev>
References: <54018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54018#issuecomment-454619320
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @worldofpeace ! Right before posting this comment version 0.0.8 came out, breaking Discord yet again... Hurray... :(

But I have quickly tested some things and everything appears to be working even without paxmark, and removing it makes it build for me on release-18.09. So I have pushed a commit bumping discord and removing the paxmark line to master and backported that to this PR
