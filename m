From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile haskellPackages.reflex
Date: Tue, 31 Jan 2017 21:31:19 +0000
Message-ID: <20200.c276498958@nixpkgs.nixlore.dev>
In-Reply-To: <20200@nixpkgs.nixlore.dev>
References: <20200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20200#issuecomment-276498958
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, reflex is living somewhat outside of Nixpkgs, despite the fact that we contain its build (due to the fact that we contain *all* Hackage packages, plain and simple). If someone wants to submit a PR to fix the build within Nixpkgs, then I'd be hugely in favor it it. I don't think that we, the Nixpkgs community, is going to support reflex per se, though, and therefore I'm closing this ticket in the hope that a PR or improved documentation finds its way into our git repository.
