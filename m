From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP KDE5: fix breakage due to set -u changes
Date: Tue, 19 Nov 2019 14:19:42 +0000
Message-ID: <73756.c555528088@nixpkgs.nixlore.dev>
In-Reply-To: <73756@nixpkgs.nixlore.dev>
References: <73756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73756#issuecomment-555528088
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding dependencies like I did is I think the wrong way because most KDE applications are now broken. That has to be due to propagation or the hook.
