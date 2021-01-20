From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterburn: init at 4.6.0
Date: Wed, 20 Jan 2021 13:50:41 +0000
Message-ID: <68680.r572237094@nixpkgs.nixlore.dev>
In-Reply-To: <68680@nixpkgs.nixlore.dev>
References: <68680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68680#pullrequestreview-572237094
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also some `initrd`-specific pieces of afterburn e.g. https://github.com/coreos/afterburn/blob/master/dracut/30afterburn/afterburn-hostname.service

but i guess we should address those in the nixos module ; not here.  

So LGTM (though I cant approve as I originally opened this)
