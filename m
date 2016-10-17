From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add dante package & accompanying service module
Date: Mon, 17 Oct 2016 11:42:22 +0000
Message-ID: <19588.c254184513@nixpkgs.nixlore.dev>
In-Reply-To: <19588@nixpkgs.nixlore.dev>
References: <19588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19588#issuecomment-254184513
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg knew I was forgetting _something_! The license is basically 4-clause BSD (reworded so the first two clauses are listed as a single combined clause, still has the 'advertising' clause). As far as platforms go, I believe Dante does apparently work on OpenBSD, NetBSD, OS X & Solaris, but as I do not have the ability to test the expression on anything other than Linux I don't think I'll put anything else down in the platforms attribute when I add it later.
