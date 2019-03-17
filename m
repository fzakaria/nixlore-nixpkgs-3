From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: update monero to v0.14.0.2
Date: Sun, 17 Mar 2019 23:31:02 +0000
Message-ID: <57247.c473726733@nixpkgs.nixlore.dev>
In-Reply-To: <57247@nixpkgs.nixlore.dev>
References: <57247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57247#issuecomment-473726733
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a looong git bisect it appears 8e811ec295424649bd7fca81ec136e2d28bf8230 introduced the issue.
However, simply downgrading Qt with `libsForQt511` doesn't work: the program produces a different error but still doesn't start.
