From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: fix build on aarch64
Date: Mon, 03 Feb 2020 10:14:44 +0000
Message-ID: <79106.r352142217@nixpkgs.nixlore.dev>
In-Reply-To: <79106@nixpkgs.nixlore.dev>
References: <79106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79106#pullrequestreview-352142217
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I recommend leaving bump of version out from this and merging it **as a fix for arm build**. If you chose to do so please change the commit message. @jonringer 's suggested name follows convention in case of updates but not if we leave it out.
