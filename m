From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Fix the xsession parameters
Date: Fri, 28 Apr 2017 20:21:15 +0000
Message-ID: <25138.c298097320@nixpkgs.nixlore.dev>
In-Reply-To: <25138@nixpkgs.nixlore.dev>
References: <25138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25138#issuecomment-298097320
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's hope that this doesn't break anything :D
But it should be pretty save (tested with all login/display managers) and after I realized that it's a bad Idea to assume that `stderr` output won't be redirected to `/dev/null` everything made sense again (that's also why it looked like SDDM wasn't providing any parameters).
