From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify usage of -git suffix
Date: Sun, 10 Apr 2016 18:14:33 +0000
Message-ID: <14572.c208034674@nixpkgs.nixlore.dev>
In-Reply-To: <14572@nixpkgs.nixlore.dev>
References: <14572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14572#issuecomment-208034674
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dislike the git prefix, I agree that it should be reserved only for cases where a snapshot/nightly version is supplied alongside a preferred/released version, if it is to be used at all. In cases where a vcs snapshot is used out of necessity, that should not leak into the name/attr. As a user, why would I ever care about that? I may care about dates or even revisions but never the type of vcs backing it (or indeed that the code comes from a checkout & not, say, a tarball off someone's floppy disk).
