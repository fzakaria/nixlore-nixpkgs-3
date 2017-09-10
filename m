From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS Manual: document assertions and warnings
Date: Sun, 10 Sep 2017 20:07:00 +0000
Message-ID: <29206.c328368222@nixpkgs.nixlore.dev>
In-Reply-To: <29206@nixpkgs.nixlore.dev>
References: <29206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29206#issuecomment-328368222
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have simplified the assertion example and I have adapted the warning example to match the assertion example more closely. In doing so, the warning example is not a real world example any more. It turns out that they are not used very often. Most of the warnings seem to be deprecations, moves and such, which are modeled differently.
