From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Fri, 07 Feb 2020 13:20:18 +0000
Message-ID: <78346.c583385930@nixpkgs.nixlore.dev>
In-Reply-To: <78346@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#issuecomment-583385930
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos yeah, that looks like the issue I had after this PR was merged. But indeed using `xsetroot` explicitly fixes that. :+1:
