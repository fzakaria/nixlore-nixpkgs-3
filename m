From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: use buildEnv for application, remove PYTHONPATH wrapper
Date: Tue, 16 Aug 2016 14:22:30 +0000
Message-ID: <16672.c240117113@nixpkgs.nixlore.dev>
In-Reply-To: <16672@nixpkgs.nixlore.dev>
References: <16672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16672#issuecomment-240117113
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, using multiple-outputs won't work; we don't just want all of `/bin`, we only want the items that are in the package we're interested in. If we take `/bin`, we also get `python`, and then we can't install multiple Python applications simultaneously. @vcunat , you can ignore my question :)
