From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fixed crossDrv, where no python is available
Date: Sun, 04 Dec 2016 15:01:05 +0000
Message-ID: <20899.c264708733@nixpkgs.nixlore.dev>
In-Reply-To: <20899@nixpkgs.nixlore.dev>
References: <20899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20899#issuecomment-264708733
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pythonSupport now defaults to false when cross building

Good.

> altered the parts that require python when evaluated in a scope where there isn't any

Why? In that case `pythonSupport` is `false` so it won't be evaluated anyway.
