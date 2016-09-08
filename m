From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add x11 service for unclutter-xfixes
Date: Thu, 08 Sep 2016 12:34:31 +0000
Message-ID: <18398.c245582800@nixpkgs.nixlore.dev>
In-Reply-To: <18398@nixpkgs.nixlore.dev>
References: <18398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18398#issuecomment-245582800
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in my opinion if `display-manager` is not pulled in on it's own, `unclutter` should respect that and just refuse to start.. `PartOf` or `BindsTo` could also be valid choices, that's why I added a :question: :wink:
