From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qbittorent qmake build error
Date: Mon, 02 May 2016 01:28:31 +0000
Message-ID: <15056.c216089902@nixpkgs.nixlore.dev>
In-Reply-To: <15056@nixpkgs.nixlore.dev>
References: <15056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15056#issuecomment-216089902
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh. I should have searched nixpkgs before spending 3 hours fixing this same issue and coming to the same solution. I was going to submit my fix and found this pull request =/

At least, I can confirm this solution fixes the issue. I've also tested the PR locally, and Travis failure seems to be not related to the change.
