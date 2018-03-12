From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: couchdb: build fails with erlang issue
Date: Mon, 12 Mar 2018 12:46:36 +0000
Message-ID: <36823.c372297540@nixpkgs.nixlore.dev>
In-Reply-To: <36823@nixpkgs.nixlore.dev>
References: <36823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36823#issuecomment-372297540
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this could be another symptom of `/bin/sh` impurity, see also #36669
