From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH is polluted when setting nix.nixPath
Date: Fri, 30 Oct 2020 17:38:52 +0000
Message-ID: <55273.c719697278@nixpkgs.nixlore.dev>
In-Reply-To: <55273@nixpkgs.nixlore.dev>
References: <55273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55273#issuecomment-719697278
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I may have misunderstood your issue I'm sorry.

The ability to explicitly set exactly what NIX_PATH ends up as.. seems like a reasonable offering! :smile_cat: 

If I understand the problem is that now NIX_PATH gets values both when setting `nix.nixPath` explicitly as well as when `nix.nixPath` is empty.

It seems fixing this is straightforward enough, the question is what is the desired/expected behavior.
I guess at this point I'd suggest leaving the current behavior to avoid more breakage, but would be good to have an intentional decision here.

And the documentation should likely clarify either way :).

Also, sorry any of this broke things for you!

---

Thoughts? :)
