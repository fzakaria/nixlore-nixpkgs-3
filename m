From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Watchman on OS X doesn't build with FSEvents
Date: Mon, 25 Apr 2016 05:04:31 +0000
Message-ID: <14309.c214132207@nixpkgs.nixlore.dev>
In-Reply-To: <14309@nixpkgs.nixlore.dev>
References: <14309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14309#issuecomment-214132207
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens You should look at the logs... It's very possible it just never go added. It's going to end up looking like the original with probably some updated patches. I think @copumpkin mainly responsible for most of the SDK stuff in Darwin.
