From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #80542 from xfix/acme-fix-a-example-com-test
Date: Wed, 19 Feb 2020 20:28:26 +0000
Message-ID: <80542.c588433421@nixpkgs.nixlore.dev>
In-Reply-To: <80542@nixpkgs.nixlore.dev>
References: <80542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80542#issuecomment-588433421
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was the test actually failing on Hydra for a.example.com or did you copy it over because it was there for b.example.com too ?

It was failing for me locally without this change. There was a commit that specifically added this for b.example.com, so I also added it for a.example.com.
