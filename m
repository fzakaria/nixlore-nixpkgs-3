From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ideas about options in NixOS
Date: Sat, 05 Aug 2017 01:51:11 +0000
Message-ID: <27927.c320387580@nixpkgs.nixlore.dev>
In-Reply-To: <27927@nixpkgs.nixlore.dev>
References: <27927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27927#issuecomment-320387580
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 3 regarding `propagatedUserEnvPkgs`, what if the intention by the user is to say that they also want to use that package, regardless of whether it is a propagated user env package or not? (As in, it is supposed to be *declarative* configuration after all. And maybe a package being propagated into the user environment was just a coincidence.) If that's the case then it might be annoying to see a warning, if that made sense. Otoh I can see the reason for warning as well, so I don't feel too strongly about this either.
