From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: More multiple outputs
Date: Thu, 15 Nov 2018 14:19:58 +0000
Message-ID: <49294.c439055564@nixpkgs.nixlore.dev>
In-Reply-To: <49294@nixpkgs.nixlore.dev>
References: <49294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49294#issuecomment-439055564
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the installer tests when they try to install procps in the user profile. I'm not sure exactly why this fails though, AFAIU all of procps's necessary outputs should be available in the system profile's closure.
