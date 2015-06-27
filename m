From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 0.187.0 -> 1.0.0
Date: Sat, 27 Jun 2015 20:21:47 +0000
Message-ID: <8421.c116133678@nixpkgs.nixlore.dev>
In-Reply-To: <8421@nixpkgs.nixlore.dev>
References: <8421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8421#issuecomment-116133678
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI build failed because the console output was longer than 10,000 lines. Basically, NixOS hits one of the fundamental limits of using TravisCI with almost every package.
