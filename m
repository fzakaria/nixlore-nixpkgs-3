From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build Intellij IDEA
Date: Tue, 08 Nov 2016 18:05:15 +0000
Message-ID: <20248.c259212314@nixpkgs.nixlore.dev>
In-Reply-To: <20248@nixpkgs.nixlore.dev>
References: <20248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20248#issuecomment-259212314
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, if you see `cannot coerce a set to a string` or something telling you there is a function when a list/set/value was expected, it means, you did not go deep enough into the attributes. It is a little hard to debug...
