From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Wed, 19 Sep 2018 16:06:36 +0000
Message-ID: <46139.c422861468@nixpkgs.nixlore.dev>
In-Reply-To: <46139@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#issuecomment-422861468
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to use `buildPython*` for it. Just create a site-packages folder, and move the modules in there. If you want to use `PYTHONPATH`, you then add that folder to it.
