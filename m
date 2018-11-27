From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Disable parallel building
Date: Tue, 27 Nov 2018 01:27:56 +0000
Message-ID: <51082.c441863153@nixpkgs.nixlore.dev>
In-Reply-To: <51082@nixpkgs.nixlore.dev>
References: <51082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51082#issuecomment-441863153
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hey, actually, it's fixed upstream: https://sourceware.org/git/?p=valgrind.git;a=commit;h=7820fc268fae4353118b6355f1d4b9e1b7eeebec

Should we instead cherry-pick this and keep parallel building?
