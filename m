From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 02 Jan 2018 03:03:19 +0000
Message-ID: <33132.c354696938@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-354696938
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for not publishing this earlier as I totally forgot about it but here's my hackish attempt - I've packaged the dependencies as well (if it makes sense to add them) sorki/nixpkgs@2508164

I just pull the repo with all submodules this makes stuff much simpler, of course if we reuse the dependencies some time in future, it make sense to package them as well. (not sure what is best practice here)

> Regarding plugins I really like what you did. To make the built-in plugin-manager working too you need to pass VERSION to make, see sorki/nixpkgs@5264512#diff-0a96701bbd982f577aab66458a659b5eR59

That is a very good advice! thanks I will include this.
