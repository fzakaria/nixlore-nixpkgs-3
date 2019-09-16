From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Mon, 16 Sep 2019 19:48:45 +0000
Message-ID: <63899.c531930183@nixpkgs.nixlore.dev>
In-Reply-To: <63899@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#issuecomment-531930183
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 16/09/19 13:50, Bjørn Forsman wrote:

@bjornfor requested changes on this pull request.

add an "...openFirewall" boolean option that defaults to false.

Kdeconnect won't work at all without those ports open,and it won't even give any error message
