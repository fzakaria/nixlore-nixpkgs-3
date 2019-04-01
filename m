From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 01 Apr 2019 08:46:43 +0000
Message-ID: <58173.c478491140@nixpkgs.nixlore.dev>
In-Reply-To: <58173@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-478491140
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And it looks like 1.4.4 is out, so might want to bump to that :).

I have bumped up the version number though for some reason I cannot work out it seems to be accepting the old sha256 hash. I don't think it should be doing this as if I purposefully break it then it says it is wrong and that it was expecting a hash which is not the one it is currently using. I've just checked and both hashes work in the derivation. Any idea what is causing this to happen and is it a problem @dtzWill
