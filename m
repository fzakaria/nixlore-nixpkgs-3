From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Sun, 27 Oct 2019 15:40:53 +0000
Message-ID: <71684.c546706252@nixpkgs.nixlore.dev>
In-Reply-To: <71684@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#issuecomment-546706252
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc I would hold off on converting a lot of the tests over to python. It will expand how much this PR is changing and make it harder to come to a decision on whether or not it should be merged. 

Even though a lot of the converted tests seem to be a 1:1 translation :)
