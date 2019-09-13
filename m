From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: fix build
Date: Fri, 13 Sep 2019 17:24:47 +0000
Message-ID: <67901.c531322755@nixpkgs.nixlore.dev>
In-Reply-To: <67901@nixpkgs.nixlore.dev>
References: <67901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67901#issuecomment-531322755
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a PR that alters netatalk to use our own libevent instead, which seems to work. Would you mind checking that out?
