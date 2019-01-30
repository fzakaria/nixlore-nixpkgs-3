From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 30 Jan 2019 07:34:07 +0000
Message-ID: <54460.c458841510@nixpkgs.nixlore.dev>
In-Reply-To: <54460@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#issuecomment-458841510
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the luaWrap for now as it doesn't look necessary for now, and what I want to do first is to update the packages so that they use lua environments. It will make my other changes easier to rebase/submit.
Could you have another look please ?
