From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: missing parentheses
Date: Thu, 22 Dec 2016 21:14:21 +0000
Message-ID: <21324.c268891856@nixpkgs.nixlore.dev>
In-Reply-To: <21324@nixpkgs.nixlore.dev>
References: <21324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21324#issuecomment-268891856
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a `lib.trivial.or` that I assume is the reason "or" is still a valid identifier. We could rename that function, but I soon as well keep it as a) I'm not a fan of alphabetical infix operators b) there is a matching `lib.trivial.and`.
