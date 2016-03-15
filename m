From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Python: update pandas, and other packages
Date: Tue, 15 Mar 2016 11:00:34 +0000
Message-ID: <13870.c196765853@nixpkgs.nixlore.dev>
In-Reply-To: <13870@nixpkgs.nixlore.dev>
References: <13870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13870#issuecomment-196765853
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a strong reason to keep pandas_17? It is never used as a dependency here. From a maintenance point of view, having only one version within nixpkgs seems easier. Keeping multiple versions can make sense if a recent version of the lib breaks existing software, but it do not seem to be applicable here.
