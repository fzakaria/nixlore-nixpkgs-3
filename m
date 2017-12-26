From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Tue, 26 Dec 2017 22:03:16 +0000
Message-ID: <33089.c354017862@nixpkgs.nixlore.dev>
In-Reply-To: <33089@nixpkgs.nixlore.dev>
References: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089#issuecomment-354017862
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti as mentioned I have revised that change in https://github.com/NixOS/nixpkgs/pull/33077#issuecomment-353993598. Would you consider that an acceptable solution? I believe that would address your concerns with regards to the usage of standard API's, and keeping our current PR checks working.
