From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Fri, 17 Jul 2015 12:20:53 +0000
Message-ID: <8844.c122259112@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-122259112
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So nixpkgs trunk has 2k more failures (9k total), and it has 6k in queue currently. Staging 2.5k with 5k in queue, it still hasn't evaluated the master->staging merge of @vcunat . But because gnutls+setuptools+samba triggered 6k builds on master, I believe it would be quite the same on staging. 

Do we want to wait for staging to finish? Because I think we're in good shape now to merge regardless, and staging is going to eventually fix many failures that are in master.

@vcunat just FYI, setuptools is also quite heavy rebuild because qt depends on python ecc..
