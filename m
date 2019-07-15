From: "Matoking" <Matoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Mon, 15 Jul 2019 18:11:39 +0000
Message-ID: <64705.c511510836@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-511510836
X-GitHub-Login: Matoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a fix to protontricks' repo in the [appinfo_parse](https://github.com/Matoking/protontricks/tree/appinfo_parse) branch. The fix should parse the appinfo.vdf file properly based on the vdf Python library developer's comment [here](https://github.com/ValvePython/vdf/issues/13#issuecomment-321700244).

The fix is working for me, but I'd like to hear if it's working on other environments besides my own first. If that's the case, I'll look into merging it into master soon. :)
