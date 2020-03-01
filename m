From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: fix build with glibc 2.30
Date: Sun, 01 Mar 2020 12:07:31 +0000
Message-ID: <81427.c593089670@nixpkgs.nixlore.dev>
In-Reply-To: <81427@nixpkgs.nixlore.dev>
References: <81427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81427#issuecomment-593089670
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't search hard enough first:
 - alternate fix: #80850
 - version update including another alternate fix: #81117 (upstream PR: https://github.com/meganz/MEGAsync/pull/313)
