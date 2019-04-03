From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Wed, 03 Apr 2019 18:00:54 +0000
Message-ID: <51842.c479596188@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-479596188
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr the symptom is the same for me, but I think it comes from hardcoded paths somewhere (see my comment above your). Does it appear only when you use a version of bundler that is different from the latest (currently 2.6) one? If so, you should try the "patch" that I quote there: https://github.com/NixOS/nixpkgs/issues/54303#issuecomment-478392848
