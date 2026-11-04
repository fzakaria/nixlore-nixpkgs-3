From: "AlienAscension" <AlienAscension@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topf: init at 0.7.0
Date: Wed, 04 Nov 2026 20:13:53 +0000
Message-ID: <559285.c6641013040@nixpkgs.nixlore.dev>
In-Reply-To: <559285@nixpkgs.nixlore.dev>
References: <559285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559285#issuecomment-6641013040
X-GitHub-Login: AlienAscension
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104201353.mFOH8mbVU2Zo9Q7CN2cDJPNZrwS7SecRu6nNGr2PruE@z>

0.6.2 is out (src sha256-frUyZtpA0iyFwHxlN5SqZ0WFfU4sMalmdkHtulg+B3I=
vendor sha256-VLZLPM1/a1Lf5ggk4pwB/AL+Drrdfmm3f9DYjvpBKcA=) 
and it needs `(buildGoModule.override { go = go_1_27; })` since its go.mod wants Go 1.27. builds fine on x86_64-linux here
