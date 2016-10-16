From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose mkOcamlPackages
Date: Sun, 16 Oct 2016 18:19:16 +0000
Message-ID: <19602.c254063933@nixpkgs.nixlore.dev>
In-Reply-To: <19602@nixpkgs.nixlore.dev>
References: <19602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19602#issuecomment-254063933
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That's great!

The changes are mostly to the toplevel, including the data-structure for the toplevel environment. We use the HOL Light theorem prover, which is run entirely at the toplevel, and we've extended the toploop module so we can get metadata on theorems proven.
