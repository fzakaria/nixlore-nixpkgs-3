From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Tue, 14 Feb 2017 21:57:14 +0000
Message-ID: <22774.c279848986@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#issuecomment-279848986
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated it to use the existing newt library. 

@FRidh I tried to figure out how to use python.withPackages but it seems to be for python modules that exist in the standard python module architecture. If you can tell me how to use it correctly in this case, I'll be happy to update the PR. I changed the PYTHONPATH to be set instead of prefixed in case python.withPackages cannot be used.
