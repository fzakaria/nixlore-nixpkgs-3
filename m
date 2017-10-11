From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add postgis 2.4.0
Date: Wed, 11 Oct 2017 17:05:28 +0000
Message-ID: <30321.c335878990@nixpkgs.nixlore.dev>
In-Reply-To: <30321@nixpkgs.nixlore.dev>
References: <30321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30321#issuecomment-335878990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it is a single test, it should be just `callTest`. `callSubTests` is for the case when there are multiple test cases (e.g. for each postgres version).
