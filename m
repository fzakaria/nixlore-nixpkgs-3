From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Sat, 02 Jun 2018 10:46:39 +0000
Message-ID: <40399.c394077765@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-394077765
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks @xeji I have rebased.

Now that there are separate NixOS modules for v5 and v6, I am more keen to get this reviewed and merged. The testing I have done is with nixops and virtualbox, with the basic host dashboard metrics, and the postgresql integration.
