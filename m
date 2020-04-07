From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] virtualbox: 6.0.14 -> 6.1.4
Date: Tue, 07 Apr 2020 13:37:07 +0000
Message-ID: <82693.c610391272@nixpkgs.nixlore.dev>
In-Reply-To: <82693@nixpkgs.nixlore.dev>
References: <82693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82693#issuecomment-610391272
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VBoxClient doesn't appear to work anymore on nixos-unstable.

`Process 1272 (VBoxClient) of user 1000 dumped core.`

Not sure how to get more information or diagnose this further, but it isn't possible to do a graphical login anymore on nixos-unstable. Display manager shows up but upon logging in screen is blank and these core dump messages show up.

edit: I can log in with VBoxVGA as adapter, but desktop resizing behaves strangely, it only resizes if I switch to a vt and back.
