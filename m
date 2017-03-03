From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ANTs: init at 2.1.0 (0gyys1lf) and update ITK accordingly
Date: Fri, 03 Mar 2017 16:26:21 +0000
Message-ID: <23376.c284000056@nixpkgs.nixlore.dev>
In-Reply-To: <23376@nixpkgs.nixlore.dev>
References: <23376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23376#issuecomment-284000056
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `seg3d` failed to build but it's already doing so for the same reason (`-Werror=format-security`) in trunk.
