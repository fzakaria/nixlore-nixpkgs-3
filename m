From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add eclipse plugins
Date: Sat, 01 Aug 2015 11:12:37 +0000
Message-ID: <9020.c126903402@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020#issuecomment-126903402
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee: Good. Btw, I think personally I'd keep the "src" parameter mandatory, because I don't think there is a use case for using the function _without_ "src" and it makes it easier to understand how to use the function.
