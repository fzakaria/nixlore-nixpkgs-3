From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sat, 23 Jan 2021 11:18:14 +0000
Message-ID: <83479.c765907656@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-765907656
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I will remove the tests, as I think the criticism in the above linked comment holds about them testing relatively little compared to the cost of evaluation.

Those are some interesting suggestions and something I will think about adding going forwards.

In particular, I wasn't aware of the systemd `LoadCredential` directive - this is very cool! My initial reaction was to ask whether there are any plans to use this for NixOS secret management, but then I searched and came across [RFC 59](https://github.com/NixOS/rfcs/pull/59#issuecomment-624723733). Thank you for sharing that!

I will look into updating the PR ASAP!
