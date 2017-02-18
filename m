From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp has wrong permissions on install
Date: Sat, 18 Feb 2017 22:41:49 +0000
Message-ID: <22413.c280880747@nixpkgs.nixlore.dev>
In-Reply-To: <22413@nixpkgs.nixlore.dev>
References: <22413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22413#issuecomment-280880747
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(not reproduced this issue, nor tried, but...) seems to me like having /tmp as a separate partition causes /tmp not to have mode 1777 as it normally should?
