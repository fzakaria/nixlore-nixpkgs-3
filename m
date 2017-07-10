From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Mon, 10 Jul 2017 01:02:05 +0000
Message-ID: <27159.c313977911@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#issuecomment-313977911
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pre-review comment: We could pull all these nodejs/yarn dependencies from the pre-built gitlab package so we don't have to add 17k lines to the repo. That should please @joachifm. :)
