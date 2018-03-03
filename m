From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Convert maintainer file entries to attributes, add github handles
Date: Sat, 03 Mar 2018 02:56:13 +0000
Message-ID: <36119.c370111168@nixpkgs.nixlore.dev>
In-Reply-To: <36119@nixpkgs.nixlore.dev>
References: <36119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36119#issuecomment-370111168
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking for commits right now, this finds quite a few accounts that are not commiters. `curl`ing the github repo is pretty slow, since github has very hard limits on the amount of requests possible (and returns HTTP `429` in that case).
