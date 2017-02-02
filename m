From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix/ngspice update
Date: Thu, 02 Feb 2017 07:08:58 +0000
Message-ID: <22355.c276884313@nixpkgs.nixlore.dev>
In-Reply-To: <22355@nixpkgs.nixlore.dev>
References: <22355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22355#issuecomment-276884313
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to master (7ea20c9e2752d5164e5a37f44a5dae9955d5d03f) and release-16.09 (1605af1eb59f432025b094bd65c768c0748ff19d).

"Next time", please add yourself to lib/maintainers.nix in a separate commit :-)

Also, changes should go to master first, then backported to release branch. This PR is directly against release-16.09 with changes not found in master.
