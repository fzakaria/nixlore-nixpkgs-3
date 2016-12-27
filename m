From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ddclient: Make it work.
Date: Tue, 27 Dec 2016 08:10:11 +0000
Message-ID: <21417.c269289626@nixpkgs.nixlore.dev>
In-Reply-To: <21417@nixpkgs.nixlore.dev>
References: <21417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269289626
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default fix: Still don't think this is a good idea. a) upstream default may change. In that case this will break hard for everyone relying on the default (which according to your speculation is almost everyone). Best of all: there would be no mitigation. b) I don't think many people are using this. The default made sense when there was a free tier and it was not owned by everyone's darling Oracle.
