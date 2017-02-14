From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Tue, 14 Feb 2017 14:00:37 +0000
Message-ID: <20444.c279714183@nixpkgs.nixlore.dev>
In-Reply-To: <20444@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#issuecomment-279714183
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more question: do people always just ask for the pom and jar combination or are there use cases for only asking for one? I'm wondering if we could cut down on the hash noise a bit by making `fetchMaven` do a recursive hash on the two files it retrieves at the same time. Not sure if that would complicate other things, but copying and pasting long strings of junk is bad enough without having to do it twice for every package 😄
