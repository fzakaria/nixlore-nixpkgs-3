From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make kubernetes dns addon more configurable
Date: Sat, 09 Mar 2019 08:16:00 +0000
Message-ID: <55834.c471157058@nixpkgs.nixlore.dev>
In-Reply-To: <55834@nixpkgs.nixlore.dev>
References: <55834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55834#issuecomment-471157058
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Good suggestion! I have added a line in the description about a use case. My opinion regarding the "ad-hocness" of the override,  is that if you need it in the future, do it in the future. There is little point in adding options for things nobody will ever need, just for symmetry's sake.

@johanot Shall we try to get this merged in, before it goes stale again?
