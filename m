From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Tue, 11 Jul 2017 13:12:37 +0000
Message-ID: <26214.c314438817@nixpkgs.nixlore.dev>
In-Reply-To: <26214@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#issuecomment-314438817
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 it's missing a corner-case where `mutableUsers = true`. Otherwise it's pretty stable. Feel free to push onto the branch, I will deal with it on Friday otherwise.
